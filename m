From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix does not clean the remaining files
Date: Sat, 11 Nov 2023 13:54:31 +0000
Message-ID: <266858.c1806823580@nixpkgs.nixlore.dev>
In-Reply-To: <266858@nixpkgs.nixlore.dev>
References: <266858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266858#issuecomment-1806823580
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[kcynk@nixos:~] nix-store --query --referrers /nix/store/sw8kbzmalpiq4kmlrp5s1zg9cjkr43rp-nixos/nixos/pkgs/servers/web-apps/freshrss
/nix/store/5bbvjnhpkzgmb2piay1002ajnlgd1yva-env-manifest.nix
/nix/store/18ic13fhdq5mgdnhym22pz2a20pci571-user-environment

sudo nix-store --query --referrers /nix/store/sw8kbzmalpiq4kmlrp5s1zg9cjkr43rp-nixos/nixos/pkgs/servers/web-apps/freshrss | xargs nix-store --delete
[sudo] password for kcynk: 
finding garbage collector roots...
0 store paths deleted, 0.00 MiB freed
error: Cannot delete path '/nix/store/18ic13fhdq5mgdnhym22pz2a20pci571-user-environment' since it is still alive. To find out why, use: nix-store --query --roots
```
