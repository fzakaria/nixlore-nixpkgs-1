From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Sun, 08 Feb 2026 22:02:52 +0000
Message-ID: <391574.rc2779925994@nixpkgs.nixlore.dev>
In-Reply-To: <391574.patch.0b68ffcf72d7@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev> <391574.patch.0b68ffcf72d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#discussion_r2779925994
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -26,19 +25,26 @@ let
> [...]
> +        Kmscon is a simple terminal emulator based on linux kernel mode setting (KMS).
> +        It is an attempt to replace the in-kernel VT implementation with a userspace console.
>        '';
>  
>        package = mkPackageOption pkgs "kmscon" { };
>  
> -      hwRender = mkEnableOption "3D hardware acceleration to render the console";
> +      hwRender = mkEnableOption "Enable hardware acceleration + DRM backend";

```suggestion
      hwRender = mkEnableOption "hardware acceleration + DRM backend";
```

`mkEnableOption` adds "Enable" or something like that to the description already.
