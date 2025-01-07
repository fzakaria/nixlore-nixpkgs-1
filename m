From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python fix venv
Date: Tue, 07 Jan 2025 15:32:39 +0000
Message-ID: <358823.rc1905635502@nixpkgs.nixlore.dev>
In-Reply-To: <358823.patch.0541966707a8@nixpkgs.nixlore.dev>
References: <358823@nixpkgs.nixlore.dev> <358823.patch.0541966707a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358823#discussion_r1905635502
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

Even if we assume that we really **DO** need to wrap/unwrap python scripts, I still don't like that we have to write to the environment here simply to disable a piece of code a few lines later in the same file.

We are using the magic `NIX_PYTHON_IN_ENV` variable here, but the only other place this variable is used in nixpkgs is in the "preamble" in `wrap-python.nix`. Why do we need to touch the environment (or search the correct line to delete like in the previous iteration of this code)?

Since we control both the wrapping and the unwrapping logic, couldn't we massively simplify all this. Keep the preamble as it was before (always set `sys.argv[0]` and call `site.addsitedir`), but add a "magic comment" to the end (say, `# NIX_PYTHON_ENV_PREAMBLE`). Then, in the unwrapping code, just delete the line with the magic comment (`sed '/NIX_PYTHON_ENV_PREAMBLE/d'`).
