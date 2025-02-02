From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: don't add extra names to ::1
Date: Sun, 02 Feb 2025 01:21:12 +0000
Message-ID: <362132.c2629190932@nixpkgs.nixlore.dev>
In-Reply-To: <362132@nixpkgs.nixlore.dev>
References: <362132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362132#issuecomment-2629190932
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just bitten by this change. When using `systemd-resolved` in its default configuration, with the (duplicate) entry for the IPv6 address removed, then `systemd-resolved` will no longer resolve any IPv6 addresses of this host (even recursively, for when a CNAME entry points to the machine's hostname). I found this out the hard way by having a Prometheus blackbox exporter check reachability of an HTTPS endpoint via both IPv4 and IPv6. One of the blackbox exporters runs on the same node as the service's reverse proxy, so suddenly it couldn't connect to the service's IPv6 address any more:

```
[root@myserver:~]# cat /etc/hosts
127.0.0.1 localhost
::1 localhost
127.0.0.2 myserver.example.org

[root@myserver:~]# resolvectl query myserver.example.org
myserver.example.org: 127.0.0.2

-- Information acquired via protocol DNS in 6.1ms.
-- Data is authenticated: yes; Data was acquired via local or encrypted transport: yes
-- Data from: synthetic

```

vs.

```
[root@myserver:~]# cat /etc/hosts
127.0.0.1 localhost
::1 localhost
127.0.0.2 myserver.example.org myserver
::1 myserver.example.org myserver

[root@myserver:~]# resolvectl query myserver.example.org
myserver.example.org: 127.0.0.1         -- link: lo
                    ::1                 -- link: lo
                    (localhost)

-- Information acquired via protocol DNS in 1.2ms.
-- Data is authenticated: yes; Data was acquired via local or encrypted transport: yes
-- Data from: synthetic

```

This seems bad. @alyssais Is there a more sensible default option that doesn't have this pitfall? The way I read your comment above, really only each IP address (host) needs to have a single line, with a single canonical domain name. Following that logic, wouldn't defaulting to something like the following work? This doesn't suffer from any of the issues mentioned above:

```
[root@myserver:~]# cat /etc/hosts
127.0.0.1 localhost myserver.example.org myserver
::1 localhost myserver.example.org myserver

[root@myserver:~]# resolvectl query myserver.example.org
myserver.example.org: ::1
                      127.0.0.1
                      (localhost)

-- Information acquired via protocol DNS in 1.1ms.
-- Data is authenticated: yes; Data was acquired via local or encrypted transport: yes
-- Data from: synthetic

```

Sure, now our FQDN is no longer the canonical name for the loopback address (which it probably shouldn't be either way?), but using the FQDN works as expected with both v4 and v6.

Edit: I should note that `myserver.example.org` (well, substitute that for my actual FQDN :laughing:) has working DNS with both `A` and `AAAA` records. So networkd's "acquired via protocol DNS" is a bit misleading if it ends up giving you information out of `/etc/hosts` anyways.
