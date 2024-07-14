From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sun, 14 Jul 2024 16:19:49 +0000
Message-ID: <326785.rc1677164617@nixpkgs.nixlore.dev>
In-Reply-To: <326785.patch.368fc1c5b12a@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev> <326785.patch.368fc1c5b12a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#discussion_r1677164617
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -1,14 +1,35 @@
> [...]
> +      # NuGet.org edits packages by signing them during upload, which makes
> +      # those packages nondeterministic depending on which source you
> +      # get them from. We fix this by stripping out the signature file.
> +      # Signing logic is https://github.com/NuGet/NuGet.Client/blob/128a5066b1438627ac69a2ffe9de564b2c09ee4d/src/NuGet.Core/NuGet.Packaging/Signing/Archive/SignedPackageArchiveIOUtility.cs#L518
> +      # Non-NuGet.org sources might not have a signature file.
> +      fixupPhase = ''
> +        runHook preFixup
> +        if zip --show-files "$out" | grep --quiet --line-regexp '[[:space:]]\+\.signature\.p7s'; then

Instead of hacking up a pipeline to check whether the archive contains a signature file, can we instead check the documented `zip` exit code?
https://linux.die.net/man/1/zip#:~:text=12%0A%0Azip%20has%20nothing%20to%20do

```bash
# Note that zip exits with exit code 12 if there is nothing to do, that is,
# if archive does not contain signature file. Both exit codes 0 and 12 are OK
# in our case.
zip --temp-path "$TMPDIR" --delete "$out" .signature.p7s || (( $? == 12 ))
```
