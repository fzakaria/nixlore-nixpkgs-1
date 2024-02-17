From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bind: 9.18.21 -> 9.18.24 #288662
Date: Sat, 17 Feb 2024 21:38:38 +0000
Message-ID: <289554.c1950378947@nixpkgs.nixlore.dev>
In-Reply-To: <289554@nixpkgs.nixlore.dev>
References: <289554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289554#issuecomment-1950378947
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll use --keep-failed in my infinite update script for the future...
```
while true
do
cd /etc/nixos/ && nix flake update && nixos-rebuild -v --keep-going --keep-failed switch --flake . && nix profile diff-closures --profile /nix/var/nix/profiles/system && nvd diff /run/booted-system /run/current-system
date
sleep 600
done
```
