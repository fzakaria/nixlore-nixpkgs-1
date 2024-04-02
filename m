From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid top-level `with ...;` in `nixos/doc/`
Date: Tue, 02 Apr 2024 00:09:51 +0000
Message-ID: <299650.rc1546987761@nixpkgs.nixlore.dev>
In-Reply-To: <299650.rc1546986554@nixpkgs.nixlore.dev>
References: <299650@nixpkgs.nixlore.dev> <299650.rc1546986554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299650#discussion_r1546987761
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -51,12 +76,11 @@ let
> [...]
>                wholeName = "${namePrefix}.${name}";
> -              guard = lib.warn "Attempt to evaluate package ${wholeName} in option documentation; this is not supported and will eventually be an error. Use `mkPackageOption{,MD}` or `literalExpression` instead.";
> +              guard = warn "Attempt to evaluate package ${wholeName} in option documentation; this is not supported and will eventually be an error. Use `mkPackageOption{,MD}` or `literalExpression` instead.";
>              in if isAttrs value then
>                scrubDerivations wholeName value
>                // optionalAttrs (isDerivation value) {
>                  outPath = guard "\${${wholeName}}";
> -                drvPath = guard drvPath;

It doesn't eval; there's no drvPath in scope. It was masked by the top-level with.
