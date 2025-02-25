From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iosched: init module
Date: Tue, 25 Feb 2025 13:13:02 +0000
Message-ID: <318600.rc1969757954@nixpkgs.nixlore.dev>
In-Reply-To: <318600.patch.3c0be38ee07c@nixpkgs.nixlore.dev>
References: <318600@nixpkgs.nixlore.dev> <318600.patch.3c0be38ee07c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318600#discussion_r1969757954
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/iosched.nix b/nixos/modules/hardware/iosched.nix
> @@ -0,0 +1,150 @@
> [...]
> +let
> +  cfg = config.hardware.block;
> +  escape = lib.strings.escape [ ''"'' ];
> +  udevValue = types.addCheck types.nonEmptyStr (x: builtins.match "[^\n\r]*" x != null) // {
> +    name = "udevValue";
> +    description = "udev rule value";
> +    descriptionClass = "noun";
> +  };

👌

This could perhaps be made available as a type or something as this should be something that is generally useful in other modules/user config.
