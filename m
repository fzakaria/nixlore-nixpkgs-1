From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/frr: staticd does not accept -f anymore in frr-9
Date: Thu, 14 Dec 2023 20:39:08 +0000
Message-ID: <274286.c1856553695@nixpkgs.nixlore.dev>
In-Reply-To: <274286@nixpkgs.nixlore.dev>
References: <274286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274286#issuecomment-1856553695
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks even more @mweinelt for contributing!

My quickfix for this issue is so far
```
services.frr.mgmt.enable = true;
environment.etc."frr/staticd.conf".text = config.services.frr.static.config;
systemd.services.staticd.serviceConfig.ExecStart = lib.mkForce "${pkgs.frr}/libexec/frr/staticd -A localhost";
```
It seems, config file location with mgmtd is now staticd.conf instead of static.conf. mgmtd is needed for staticd to get configured.
