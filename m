From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages.backendStdenv.cc: gccForLibs
Date: Fri, 12 Jan 2024 08:54:43 +0000
Message-ID: <275947.rc1450077925@nixpkgs.nixlore.dev>
In-Reply-To: <275947.patch.8eda4c36a50d@nixpkgs.nixlore.dev>
References: <275947@nixpkgs.nixlore.dev> <275947.patch.8eda4c36a50d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275947#discussion_r1450077925
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -259,6 +262,25 @@ stdenv.mkDerivation {
> [...]
> +      if (!givenLibcxx) && givenGccForLibs then
> +        { kind = "libstdc++"; package = gccForLibs; solib = gccForLibs_solib; }
> +      else if givenLibcxx then
> +        { kind = "libc++"; package = libcxx;  solib = libcxx_solib;}
> +      else
> +      # We're probably using the `libstdc++` that came with our `gcc`.
> +      # TODO: this is maybe not always correct?
> +      # TODO: what happens when `nativeTools = true`?

Any further notes or comments on the two TODOs? If they're still TODO, would you mind adding a bit more description to them or making an issue to follow up on them so they're not lost?
