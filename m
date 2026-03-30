From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fex: init module
Date: Mon, 30 Mar 2026 10:36:13 +0000
Message-ID: <379544.rc3008954239@nixpkgs.nixlore.dev>
In-Reply-To: <379544.patch.d351564da017@nixpkgs.nixlore.dev>
References: <379544@nixpkgs.nixlore.dev> <379544.patch.d351564da017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379544#discussion_r3008954239
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/fex.nix b/nixos/modules/virtualisation/fex.nix
> @@ -0,0 +1,337 @@
> [...]
> +      default = { };
> +      defaultText = "(all libraries supported by FEX)";
> +      description = "Guest libraries to forward to host-native versions.";
> +    };
> +
> +    extraPackages = lib.mkOption {
> +      type = lib.types.functionTo (lib.types.listOf lib.types.package);
> +      default = pkgs: [ ];

qbisi & cidkidnix say that `vulkaninfo` segfaults with library forwarding enabled 

Disabling forwarded libs and manually setting `VK_ICD_FILENAMES` partially works but breaks OpenGL

Since `libvulkan` is in the defaults, users will hit this on first use, consider removing it from defaults until the root cause is sorted out, or at least noting it
