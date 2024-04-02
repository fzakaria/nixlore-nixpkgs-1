From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid top-level `with ...;` in `nixos/doc/`
Date: Tue, 02 Apr 2024 00:19:03 +0000
Message-ID: <299650.rc1546993083@nixpkgs.nixlore.dev>
In-Reply-To: <299650.rc1546986554@nixpkgs.nixlore.dev>
References: <299650@nixpkgs.nixlore.dev> <299650.rc1546986554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299650#discussion_r1546993083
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

I'd be glad to, but I don't understand how it's a bug if the code wasn't ever evaluated in the first place. Doesn't that just meet the definition of dead code?

Definitely this code meant to do something, and I'd be happy to help make it do whatever it was meant to do.
