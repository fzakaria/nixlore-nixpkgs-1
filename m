From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVarsWith: init
Date: Sat, 14 Dec 2024 18:42:37 +0000
Message-ID: <360771.rc1885353143@nixpkgs.nixlore.dev>
In-Reply-To: <360771.patch.4ce241c88276@nixpkgs.nixlore.dev>
References: <360771@nixpkgs.nixlore.dev> <360771.patch.4ce241c88276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360771#discussion_r1885353143
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-vars/default.nix b/pkgs/build-support/replace-vars/default.nix
> @@ -45,42 +59,66 @@ let
> [...]
> -        grep -Poe ${regex} "$out"
> -        echo Use the more precise '`substitute`' function if this check is in error.
> -        exit 1
> +  optionalAttrs =
> +    if (builtins.intersectAttrs attrs forcedAttrs == { }) then
> +      builtins.removeAttrs attrs [ "replacements" ]
> +    else
> +      throw "Passing any of ${builtins.concatStringsSep ", " (builtins.attrNames forcedAttrs)} to replaceVarsWith is not supported.";

Amazing. It's like a typed language, almost. 😁
