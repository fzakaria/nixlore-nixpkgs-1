From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/klipper: allow overriding firmware package
Date: Wed, 13 Dec 2023 08:58:56 +0000
Message-ID: <263365.rc1425043752@nixpkgs.nixlore.dev>
In-Reply-To: <263365.patch.556fd110eecd@nixpkgs.nixlore.dev>
References: <263365@nixpkgs.nixlore.dev> <263365.patch.556fd110eecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263365#discussion_r1425043752
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -125,6 +125,9 @@ in
>                  type = path;
>                  description = lib.mdDoc "Path to firmware config which is generated using `klipper-genconf`";
>                };
> +              package = lib.mkPackageOptionMD pkgs "klipper-firmware" {

nonblocking nit: This will probably be fixed in a later treewide PR, but I'll just leave a comment about it here.

```suggestion
              package = lib.mkPackageOption pkgs "klipper-firmware" {
```
