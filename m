From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sun, 14 Jul 2024 14:58:04 +0000
Message-ID: <326785.rc1677151841@nixpkgs.nixlore.dev>
In-Reply-To: <326785.rc1677100522@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev> <326785.rc1677100522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#discussion_r1677151841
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

Yeah, with that patch:

```
error: builder for '/nix/store/i5pp5v40s5mcp5p7vw6w9cahdnn4cb0r-Microsoft.AspNetCore.Connections.Abstractions.2.2.0.nupkg.drv' failed with exit code 10;
       last 10 log lines:
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > Running phase: fixupPhase
       > calling 'preFixup' function hook '_moveToShare'
       > calling 'preFixup' function hook '_multioutDocs'
       > calling 'preFixup' function hook '_multioutDevs'
       > zip I/O error: Permission denied
```
