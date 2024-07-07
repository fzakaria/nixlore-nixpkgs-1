From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: system configuration with xserver (after system's python version bump to 3.12?)
Date: Sun, 07 Jul 2024 05:51:59 +0000
Message-ID: <325070.c2212333098@nixpkgs.nixlore.dev>
In-Reply-To: <325070@nixpkgs.nixlore.dev>
References: <325070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325070#issuecomment-2212333098
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! 
I'm trying to be useful to the NixOS community =), so I have this script:
```
while true
do
date
cd /etc/nixos/ && nix flake update && nixos-rebuild -v --fast --keep-going --keep-failed switch --flake . && nix profile diff-closures --profile /nix/var/nix/profiles/system && nvd diff /run/booted-system /run/current-system
date
df -i /
sleep 600
done
```
and I can see and react if any problem occurs.
(a 10 minute cycle allows me to find the problematic commit more accurately)
And I can say that this happens _very_ rarely with the master branch
