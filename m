From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sun, 14 Jul 2024 19:08:16 +0000
Message-ID: <326785.rc1677189510@nixpkgs.nixlore.dev>
In-Reply-To: <326785.rc1676955534@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev> <326785.rc1676955534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#discussion_r1677189510
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -1,14 +1,30 @@
> [...]
> +    stdenvNoCC.mkDerivation {
>        name = "${pname}.${version}.nupkg";
> -      # There is no need to verify whether both sha256 and hash are
> -      # valid here, because nuget-to-nix does not generate a deps.nix
> -      # containing both.
> -      inherit url sha256 hash;
> +      src = fetchurl {
> +        name = "${pname}.${version}.nupkg.${url}";

It doesn't *have* to have a different name, I guess - they're distinguished by their input hashes, in the input-addressed store, or they are content-identical and distinguished by content hash (if signature was stripped) or deduplicated (if no signature) in the content-addressed store. They could both just be called `${pname}.${version}.nupkg`.
