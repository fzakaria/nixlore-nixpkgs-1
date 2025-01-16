From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python fix venv
Date: Thu, 16 Jan 2025 17:58:07 +0000
Message-ID: <358823.rc1918974453@nixpkgs.nixlore.dev>
In-Reply-To: <358823.rc1905635502@nixpkgs.nixlore.dev>
References: <358823@nixpkgs.nixlore.dev> <358823.rc1905635502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358823#discussion_r1918974453
X-GitHub-Login: ruro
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

Actually, now that I started thinking about the `.$prg-wrapped` scripts, I am suddenly unsure if the current "unwrapping" implementation is 100% correct.

The "wrapping" performed in `wrap-python.nix` consists of two parts:
1) `$prg` - is a bash script produced by `wrapProgram` that add stuff to `$PATH`, sets `PYTHONNOUSERSITE` and then calls `.$prg-wrapped` (2)
2) `.$prg-wrapped` - is a patched version of the original python script that is being wrapped, but with a magic preamble that sets `argv[0]` back to `$prg` (1) and sets up the site dir appropriately

The current "unwrapping" logic replaces `$prg` with `.$prg-wrapped`, but with the `argv[0]` and site dir logic disabled and with a different shebang (pointing to the python interpreter with the correct environment setup).

However, this might be subtly wrong, since it only accounts for (2) in the original wrapping logic. At the very least, `PYTHONNOUSERSITE` is no longer being set. Additionally, `PATH` isn't being set correctly (although it seems that this problem is present in the current master anyway). I think that ideally, the currently constructed `bin` folder should be added to the `PATH`.
