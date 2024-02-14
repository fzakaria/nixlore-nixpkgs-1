From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add stack clash protection hardening flag
Date: Wed, 14 Feb 2024 19:39:26 +0000
Message-ID: <288748.rc1489972800@nixpkgs.nixlore.dev>
In-Reply-To: <288748.patch.df3075f23509@nixpkgs.nixlore.dev>
References: <288748@nixpkgs.nixlore.dev> <288748.patch.df3075f23509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288748#discussion_r1489972800
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -663,6 +663,8 @@ stdenv.mkDerivation {
>        hardening_unsupported_flags+=" stackprotector fortify pie pic"
>      '' + optionalString targetPlatform.isMicroBlaze ''
>        hardening_unsupported_flags+=" stackprotector"
> +    '' + optionalString targetPlatform.isAarch32 ''
> +      hardening_unsupported_flags + =" stackclashprotection"

Is this compiler-specific? If so you can set it in the new-ish `hardeningUnsupportedFlagsByTargetPlatform` passthru on the compiler (I feel some of the above are probably candidates for moving there too).
