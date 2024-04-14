From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ydotool: refactor ; nixos/ydotool: init module & nixosTest
Date: Sun, 14 Apr 2024 08:50:10 +0000
Message-ID: <303745.rc1564569207@nixpkgs.nixlore.dev>
In-Reply-To: <303745.patch.73d91cdd70bf@nixpkgs.nixlore.dev>
References: <303745@nixpkgs.nixlore.dev> <303745.patch.73d91cdd70bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303745#discussion_r1564569207
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ydotool.nix b/nixos/modules/programs/ydotool.nix
> @@ -0,0 +1,87 @@
> [...]
> +    enable = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = ''
> +        Enables ydotoold system service and installs ydotool.
> +        Add yourself to the 'ydotool' group to be able to use it.
> +      '';
> +    };

```suggestion
    enable = lib.mkEnableOption ''
      ydotoold system service and install ydotool.
      Add yourself to the 'ydotool' group to be able to use it.
    '';
```
