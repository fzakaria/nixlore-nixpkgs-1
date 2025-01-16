From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python fix venv
Date: Thu, 16 Jan 2025 17:29:55 +0000
Message-ID: <358823.rc1918939581@nixpkgs.nixlore.dev>
In-Reply-To: <358823.rc1905635502@nixpkgs.nixlore.dev>
References: <358823@nixpkgs.nixlore.dev> <358823.rc1905635502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358823#discussion_r1918939581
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

> Could be that at some point something else in nixpkgs wraps a wrapped python executable and then this code tries to undo the preamble which proceeds to delete the other wrap because it ended up on the same line.

I don't think that this is possible, because that would imply that this hypothetical wrapping code inserts the code onto the same line with already existing code (which is broken anyway) instead of inserting a new line (like this wrapping code does).

If anything, I think that my proposed solution might be slightly more robust, because it would actually verify (by checking for the presence of the magic comment) that the script that we are trying to unwrap **was** actually wrapped by `wrap-python.nix`.

Also, I noticed, that the current code doesn't clean up the `.$prg-wrapped` scripts after replacing `$prg` with the proper "unwrapped" version.

> As for the still remaining reference, yeah you're right I didn't think of that. With my solution it's not possible to get rid of it.

I think, that once we've verified that the `NIX_PYTHON_ENV_PREAMBLE` comment is present in the file, removing the old shebang line should be 100% safe, since the shebang line **must** be the first line in the script for it to function as a shebang in the first place.

---

Please, let me know if you are planning on adding any of the changes that I've suggested in the previous review. No pressure, if you are busy or unwilling to add these changes (I understand your reasoning for implementing the current approach, even if I still think that we ought to try to remove as much of this wrapping/unwrapping cruft as possible). I'd just like to know if it's worth waiting for you to add these changes or if I should make my own PR.
