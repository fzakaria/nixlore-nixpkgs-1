From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/sysfs: init module
Date: Thu, 20 Mar 2025 10:11:18 +0000
Message-ID: <391329.rc2005243558@nixpkgs.nixlore.dev>
In-Reply-To: <391329.rc2005207347@nixpkgs.nixlore.dev>
References: <391329@nixpkgs.nixlore.dev> <391329.rc2005207347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391329#discussion_r2005243558
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
> @@ -110,7 +112,7 @@ let
>  
>    # generates a single entry for a tmpfiles.d rule
>    settingsEntryToRule = path: entry: ''
> -    '${entry.type}' '${path}' '${entry.mode}' '${entry.user}' '${entry.group}' '${entry.age}' ${entry.argument}
> +    '${entry.type}' '${path}' '${entry.mode}' '${entry.user}' '${entry.group}' '${entry.age}' ${escapeArgument entry.argument}

It certainly will.

If we remove the `"\\"` element from the `escapeC` argument list, it should allow pre‐escaped arguments, but that feels a bit hacky.

grep’ing for typical escape sequences like `\x20` and `\x0a` as well as `escapeC` in nixpkgs shows that there are no pre‐escaped tmpfiles arguments used in nixpkgs itself.

Escaping the argument is rarely needed for most use cases and probably rarely used, so perhaps we could just check for `\\x[0-9A-Fa-f]{2}` occurrence in the option value and issue a warning.
