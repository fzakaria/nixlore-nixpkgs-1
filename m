From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix does not clean the remaining files
Date: Sat, 11 Nov 2023 14:18:59 +0000
Message-ID: <266858.c1806829076@nixpkgs.nixlore.dev>
In-Reply-To: <266858@nixpkgs.nixlore.dev>
References: <266858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266858#issuecomment-1806829076
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
grep nix /etc/nixos/configuration.conf
nix.settings.experimental-features = [ "nix-command" ];
sudo nixos-rebuild switch

[kcynk@nixos:~] sudo nix store delete --ignore-liveness /nix/store/sw8kbzmalpiq4kmlrp5s1zg9cjkr43rp-nixos/nixos/pkgs/servers/web-apps/freshrss
0 store paths deleted, 0.00 MiB freed
error: Cannot delete path '/nix/store/sw8kbzmalpiq4kmlrp5s1zg9cjkr43rp-nixos' since it is still alive. To find out why, use: nix-store --query --roots

[kcynk@nixos:~] sudo nix-store --query --roots /nix/store/sw8kbzmalpiq4kmlrp5s1zg9cjkr43rp-nixos/nixos/pkgs/servers/web-apps/freshrss
removing stale link from '/nix/var/nix/gcroots/auto/9g1mgvqfhlgw56vjanjsc96pznafm0c3' to '/tmp/nixos-rebuild.BZ6w8a/nix'
removing stale link from '/nix/var/nix/gcroots/auto/v1ychyhf92phfq3q30h1aqscw191hyi1' to '/tmp/nix-build-18502-0/result'
removing stale link from '/nix/var/nix/gcroots/auto/rm0qjaxlggkzdwnsmsdfk521qw0ld493' to '/tmp/nix-build-18475-0/result'
removing stale link from '/nix/var/nix/gcroots/auto/zr57fvv42ysai0xgnd1p5jhny9i9c10d' to '/tmp/nixos-rebuild.BZ6w8a/nix.drv'
/proc/20282/environ -> /nix/store/sw8kbzmalpiq4kmlrp5s1zg9cjkr43rp-nixos
/proc/20284/environ -> /nix/store/sw8kbzmalpiq4kmlrp5s1zg9cjkr43rp-nixos
/nix/var/nix/profiles/per-user/root/channels-3-link -> /nix/store/18ic13fhdq5mgdnhym22pz2a20pci571-user-environment

[kcynk@nixos:~] find /nix/store -name freshrss
/nix/store/sw8kbzmalpiq4kmlrp5s1zg9cjkr43rp-nixos/nixos/pkgs/servers/web-apps/freshrss

[kcynk@nixos:~/Downloads] printenv -0 > env
[kcynk@nixos:~/Downloads] grep -i freshrss env 
[kcynk@nixos:~/Downloads] 

[root@nixos:~] printenv -0 > env
[root@nixos:~] grep -i fresh env 
[root@nixos:~] 


```
