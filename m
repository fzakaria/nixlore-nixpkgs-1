From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Sat, 03 Feb 2024 02:18:09 +0000
Message-ID: <285233.rc1476921015@nixpkgs.nixlore.dev>
In-Reply-To: <285233.patch.cee13123c01a@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev> <285233.patch.cee13123c01a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#discussion_r1476921015
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -15,73 +16,226 @@ let
> [...]
> +        "pcmanfm"
> +        "qtxdg-mat"
> +        "run-mailcap"
> +        "rundll32.exe"
> +        "wslpath"
> +
> +        # actually part of a doc string, resholve bug?
> +        "troublesome"

```suggestion
```
We discussed this out of band on Matrix, but: OSH is parsing this right, and the problem is just some compounding problems in the source and build system:
1. They're using a command substitution _as an example_ in their docs, which get rendered into an unquoted here document. Since it isn't quoted, the shell will evaluate the commands it contains.
2. One of their build steps, probably whichever renders their documentation into the here document, also wraps it. Linebreaks are valid within a command substitution, so resholve correctly expects "troublesome" to be a command. (You'd literally see a command-not-found error for troublesome if you invoked the help option for the command.)

For now, we can work around this with something like:
```
substituteInPlace $out/bin/xdg-* --replace "<< _MANUALPAGE" "<<'_MANUALPAGE'"
```
Reported this upstream at https://gitlab.freedesktop.org/xdg/xdg-utils/-/issues/243
