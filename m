From: "antipatico" <antipatico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] balatro: init at 1.0.1n, lovely-injector: init at 0.6.0
Date: Wed, 04 Sep 2024 17:51:59 +0000
Message-ID: <338610.rc1744203772@nixpkgs.nixlore.dev>
In-Reply-To: <338610.rc1740208218@nixpkgs.nixlore.dev>
References: <338610@nixpkgs.nixlore.dev> <338610.rc1740208218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338610#discussion_r1744203772
X-GitHub-Login: antipatico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +    mkdir -p $out/share/{applications,icons}
> +
> +    # "Patch" game and extract icon
> +    tmpdir=$(mktemp -d)
> +    7z x ${balatroExe} -o$tmpdir -y
> +    patch $tmpdir/globals.lua < $src/globals.patch

The patch is needed so that the 'Linux' platform behave the same as the other Desktops.
The patch does the following:
* Set the automatic save timer to a lower value compared to the standard one
* Enables the discord button on the main screen
* Enables the language options in the main screen

Looking again at it, I noticed that the `CRASH_REPORTS` and the `NO_ACHIEVEMENTS` variables could be omitted from the patch, since CRASH_REPORTS is false by default and NO_ACHIEVEMENTS works well since Steam (or another achievement system) is not present in this installation (thus showing an in-game animation for the achievement).

EDIT: it could make sense to make this a variable (such as `withMods`) and set it to false by default. For users with mods enable (which would be the default), a cleaner way to patch the game is using lovely directly. This obviously would involve extra steps by the user (dropping a file in `~/.config/Balatro/Mods/LinuxBasic`), but it would keep the installation more "clean".
