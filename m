From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sun, 14 Jul 2024 10:11:12 +0000
Message-ID: <326785.rc1677100522@nixpkgs.nixlore.dev>
In-Reply-To: <326785.patch.368fc1c5b12a@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev> <326785.patch.368fc1c5b12a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#discussion_r1677100522
X-GitHub-Login: Smaug123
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

I just couldn't make `zip -d` work on a path that's in the Nix store. I tried in about eight different configurations (including with `install -Dm644` in the install phase, or explicit `chmod` in the fixup phase). So we're back to using a temp file.
