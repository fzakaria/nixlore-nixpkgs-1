From: "ashuramaruzxc" <ashuramaruzxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unbound: checkconf fails when remote-control is enabled
Date: Mon, 04 Mar 2024 12:02:39 +0000
Message-ID: <293001.c1976427643@nixpkgs.nixlore.dev>
In-Reply-To: <293001@nixpkgs.nixlore.dev>
References: <293001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293001#issuecomment-1976427643
X-GitHub-Login: ashuramaruzxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you get the unchecked config file from your store?

~~Yeah but i don't know exactly how would i do it, even tho it shows some build information but i cannot find it in store at all~~
Found it, looks normal to me, all files are on place with appropriate permissions to them.
Not sure what may cause such behaviour. Even checked if previous configuration and new configuration are identical and i found that they're completely identical except for double new line in the .conf
new configuration:
```conf
remote-control:
  control-cert-file: /var/lib/unbound/unbound_control.pem
  control-enable: yes
  control-interface: 127.0.0.1
  control-interface: ::1
  control-interface: 172.16.31.1
  control-interface: fd17:216b:31bc:1::1
  control-key-file: /var/lib/unbound/unbound_control.key
  control-port: 8953
  server-cert-file: /var/lib/unbound/unbound_server.pem
  server-key-file: /var/lib/unbound/unbound_server.key


```
