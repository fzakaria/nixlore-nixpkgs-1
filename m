From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf: use correct output files when used with dnsmasq
Date: Sun, 27 Oct 2024 06:28:49 +0000
Message-ID: <349320.c2439873629@nixpkgs.nixlore.dev>
In-Reply-To: <349320@nixpkgs.nixlore.dev>
References: <349320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349320#issuecomment-2439873629
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood This change means the resolvconf service additionally needs a `After` and `Requires` dependencies on the dnsmasq service, as the specified files otherwise *may* not yet exist and the service will fail like so:
```
Oct 27 16:34:14 terminus-2 systemd[1]: Starting resolvconf update...
Oct 27 16:34:16 terminus-2 resolvconf-start[2130]: chgrp: cannot access '/etc/dnsmasq-conf.conf': No such file or directory
Oct 27 16:34:16 terminus-2 resolvconf-start[2130]: chgrp: cannot access '/etc/dnsmasq-resolv.conf': No such file or directory
Oct 27 16:34:16 terminus-2 systemd[1]: resolvconf.service: Main process exited, code=exited, status=1/FAILURE
Oct 27 16:34:16 terminus-2 systemd[1]: resolvconf.service: Failed with result 'exit-code'.
Oct 27 16:34:16 terminus-2 systemd[1]: Failed to start resolvconf update.
```
