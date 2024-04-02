From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid top-level `with ...;` in `nixos/doc/`
Date: Tue, 02 Apr 2024 00:22:05 +0000
Message-ID: <299650.rc1546994653@nixpkgs.nixlore.dev>
In-Reply-To: <299650.rc1546986554@nixpkgs.nixlore.dev>
References: <299650@nixpkgs.nixlore.dev> <299650.rc1546986554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299650#discussion_r1546994653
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

To answer the question here since it got asked here: this is not dead code because the purpose of the code is to ensure that it will not be used - hence the `lib.warn` line. It exists to let people know what to do in case they eventually hit this code by accident. If the code isn't ever evaluated, it's doing its job.
