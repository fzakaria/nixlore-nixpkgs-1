From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python fix venv
Date: Tue, 07 Jan 2025 16:16:33 +0000
Message-ID: <358823.rc1905716381@nixpkgs.nixlore.dev>
In-Reply-To: <358823.rc1905635502@nixpkgs.nixlore.dev>
References: <358823@nixpkgs.nixlore.dev> <358823.rc1905635502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358823#discussion_r1905716381
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
> @@ -42,7 +42,15 @@ let
>              if [ -f "$prg" ]; then
>                rm -f "$out/bin/$prg"
>                if [ -x "$prg" ]; then
> -                makeWrapper "$path/bin/$prg" "$out/bin/$prg" --set NIX_PYTHONPREFIX "$out" --set NIX_PYTHONEXECUTABLE ${pythonExecutable} --set NIX_PYTHONPATH ${pythonPath} ${lib.optionalString (!permitUserSite) ''--set PYTHONNOUSERSITE "true"''} ${lib.concatStringsSep " " makeWrapperArgs}
> +                if [ -f ".$prg-wrapped" ] && ( cat ".$prg-wrapped" | head -n 1 | grep -q "python" ) ; then
> +                  echo "#!${pythonExecutable}" >> "$out/bin/$prg"
> +                  echo "import os" >> "$out/bin/$prg"
> +                  echo 'os.environ["NIX_PYTHON_IN_ENV"] = "true"' >> "$out/bin/$prg"

Right the magic comment thing would work and is quite easy to do. I'm personally hesitant to do it that way because deleting anything carries the risk of breaking things. Could be that at some point something else in nixpkgs wraps a wrapped python executable and then this code tries to undo the preamble which proceeds to delete the other wrap because it ended up on the same line. I know it's very unlikely but it just doesn't seem like a clean approach, neither is my solution, it's awful in a different way.

As for the still remaining reference, yeah you're right I didn't think of that. With my solution it's not possible to get rid of it.

Thanks for the daily drive, I don't use any python things on my laptop sadly.
