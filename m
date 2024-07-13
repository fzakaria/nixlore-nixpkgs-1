From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sat, 13 Jul 2024 21:52:04 +0000
Message-ID: <326785.rc1676955769@nixpkgs.nixlore.dev>
In-Reply-To: <326785.patch.368fc1c5b12a@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev> <326785.patch.368fc1c5b12a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#discussion_r1676955769
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -1,14 +1,30 @@
> [...]
> +      # NuGet.org edits packages by signing them during upload, which makes
> +      # those packages nondeterministic. Strip out the signature file.
> +      # Signing logic is https://github.com/NuGet/NuGet.Client/blob/128a5066b1438627ac69a2ffe9de564b2c09ee4d/src/NuGet.Core/NuGet.Packaging/Signing/Archive/SignedPackageArchiveIOUtility.cs#L518
> +      # Non-NuGet.org sources might not have a signature file.
> +      fixupPhase = ''
> +        tmp_file=$(mktemp tmp-XXXXXXXX.zip)
> +        cp "$out" "$tmp_file"
> +        zip -d "$tmp_file" .signature.p7s || true

what sort of error are we ignoring here?  just cases where there's no signature?  It would be nice to do this in a more explicit way, but I suppose that might be difficult
