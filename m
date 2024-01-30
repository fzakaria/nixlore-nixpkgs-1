From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: remove default systemd dependencies
Date: Tue, 30 Jan 2024 12:32:47 +0000
Message-ID: <284627.c1916746606@nixpkgs.nixlore.dev>
In-Reply-To: <284627@nixpkgs.nixlore.dev>
References: <284627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284627#issuecomment-1916746606
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As another data point, `ufw.service` on Ubuntu has the following `[Unit]` section:

```
[Unit]
Description=Uncomplicated firewall
Documentation=man:ufw(8)
DefaultDependencies=no
Before=network-pre.target
Wants=network-pre.target local-fs.target
After=local-fs.target
```

They use `DefaultDependencies=no`, but have `local-fs.target` in there (and don't have the `shutdown.target` in conflicts). Maybe because they don't want to turn the firewall off on shutdown?

https://github.com/systemd/systemd/issues/10210 also mentions about some (surprising to some) behaviour if `DefaultDependencies=no`.

It feels like we're all moving in some muddy waters, I'd feel more comfortable if we'd get some clarity first.
