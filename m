From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bolt: add a services.hardware.bolt.package option
Date: Sat, 17 Feb 2024 12:16:08 +0000
Message-ID: <289401.rc1493324690@nixpkgs.nixlore.dev>
In-Reply-To: <289401.patch.ad029745ce8b@nixpkgs.nixlore.dev>
References: <289401@nixpkgs.nixlore.dev> <289401.patch.ad029745ce8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289401#discussion_r1493324690
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bolt.nix b/nixos/modules/services/hardware/bolt.nix
> @@ -20,15 +19,13 @@ with lib;
>          '';
>        };
>  
> +      package = mkPackageOption pkgs "bolt" { };

Noting that https://nixos.org/manual/nixos/unstable/#sec-option-declarations-util says:

> You shouldn’t necessarily make package options for all of your modules. You can always overwrite a specific package throughout nixpkgs by using [nixpkgs overlays](https://nixos.org/manual/nixpkgs/stable/#chap-overlays).

This doesn't seem to imply "don't", and the declarative `package` option is still nicer
