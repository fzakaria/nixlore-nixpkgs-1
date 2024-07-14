From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sun, 14 Jul 2024 15:54:23 +0000
Message-ID: <326785.rc1677160571@nixpkgs.nixlore.dev>
In-Reply-To: <326785.rc1677100522@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev> <326785.rc1677100522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#discussion_r1677160571
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -1,14 +1,34 @@
> [...]
> +      # Non-NuGet.org sources might not have a signature file.
> +      fixupPhase = ''
> +        runHook preFixup
> +        if zip --show-files "$out" | grep --quiet --line-regexp '[[:space:]]\+\.signature\.p7s'; then
> +          local tmp_file
> +          tmp_file=$(mktemp tmp-XXXXXXXX.zip)
> +          cp "$out" "$tmp_file"
> +          zip -d "$tmp_file" .signature.p7s

>I guess we should assume that zip -d might want to write a temp file next to the target zip, which would be bad in the nix store.

Would it make sense to use zip’s `-b`/`--temp-path` flag?
https://linux.die.net/man/1/zip#:~:text=%2Db%20path%0A%2D%2Dtemp%2Dpath%20path,destination%20file%20system%2E
E.g. `zip --temp-path "$TMPDIR" --delete "$out" .signature.p7s`

I assume `zip` cleans up temporary directory after itself (it uses `rename`) so it shouldn’t be much of an issue with `nix-shell` or `nix develop`.
