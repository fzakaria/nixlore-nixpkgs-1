From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Tue, 04 Mar 2025 20:52:38 +0000
Message-ID: <386368.rc1980211791@nixpkgs.nixlore.dev>
In-Reply-To: <386368.rc1980113391@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.rc1980113391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1980211791
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -0,0 +1,217 @@
> [...]
> +
> +    forceMbr = mkOption {
> +      default = false;
> +      type = types.bool;
> +      description = ''
> +        Force MBR detection to work even if the safety checks fail, use absolutely only if necessary!
> +      '';
> +    };

Any particular reason? I think we can and should utilise the functions available for us, we can add a `default = true;` for options that need it in mkEnableOption.

My main reason for suggesting is: this removes redundant code, allowing for easier refactor, and Nixpkgs as big as it is, it's gonna be even bigger in coming years. We already have 100k+ packages, saving space and reusing code is good practice and should be adopted in new contributions.
