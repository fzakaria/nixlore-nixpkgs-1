From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid top-level `with ...;` in `nixos/doc/`
Date: Tue, 02 Apr 2024 00:19:07 +0000
Message-ID: <299650.rc1546993134@nixpkgs.nixlore.dev>
In-Reply-To: <299650.rc1546986554@nixpkgs.nixlore.dev>
References: <299650@nixpkgs.nixlore.dev> <299650.rc1546986554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299650#discussion_r1546993134
X-GitHub-Login: DanielSidhion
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

I was writing the suggestion! :) Couldn't suggest a fix here because GH doesn't like suggestion on removed lines. Here it is: https://github.com/NixOS/nixpkgs/pull/299650#discussion_r1546992510
