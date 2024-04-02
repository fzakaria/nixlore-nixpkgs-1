From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid top-level `with ...;` in `nixos/doc/`
Date: Tue, 02 Apr 2024 00:18:06 +0000
Message-ID: <299650.rc1546992510@nixpkgs.nixlore.dev>
In-Reply-To: <299650.patch.58f791c7652b@nixpkgs.nixlore.dev>
References: <299650@nixpkgs.nixlore.dev> <299650.patch.58f791c7652b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299650#discussion_r1546992510
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -51,12 +76,11 @@ let
> [...]
>              let
>                wholeName = "${namePrefix}.${name}";
> -              guard = lib.warn "Attempt to evaluate package ${wholeName} in option documentation; this is not supported and will eventually be an error. Use `mkPackageOption{,MD}` or `literalExpression` instead.";
> +              guard = warn "Attempt to evaluate package ${wholeName} in option documentation; this is not supported and will eventually be an error. Use `mkPackageOption{,MD}` or `literalExpression` instead.";
>              in if isAttrs value then
>                scrubDerivations wholeName value
>                // optionalAttrs (isDerivation value) {
>                  outPath = guard "\${${wholeName}}";

Can't make a suggestion on the deleted line, so on a new comment. Let's fix the bug:

```suggestion
                outPath = guard "\${${wholeName}}";
                drvPath = guard value.drvPath;
```
