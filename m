From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Sun, 04 Feb 2024 02:33:24 +0000
Message-ID: <285233.rc1477165017@nixpkgs.nixlore.dev>
In-Reply-To: <285233.patch.cee13123c01a@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev> <285233.patch.cee13123c01a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#discussion_r1477165017
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -15,73 +16,233 @@ let
> [...]
> +        "dcop"
> +        "mate-screensaver-command"
> +        "xautolock"
> +        "xscreensaver-command"
> +        "xset"
> +      ];
> +      keep = {
> +        "$lockfile_command" = true;

`keep."$lockfile_command"` _could_ be `fix."$lockfile_command" = [ "lockfile" ];` (or equivalent) if there's a better impl.

If grep is to be believed, `lockfile` may be in `lockfileProgs`:

			pkgs/tools/system/logcheck/default.nix:22:    sed -i -e 's|! -f /usr/bin/lockfile|! -f ${lockfileProgs}/bin/lockfile|' \

I couldn't confirm it's there since `lockfileProgs` is marked broken on macOS (but I did confirm it actually fails to build on x86_64-darwin).

Edit: mea culpa; I didn't notice the lockfile function, which made this introduce recursion.
