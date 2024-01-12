From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages.backendStdenv.cc: gccForLibs
Date: Fri, 12 Jan 2024 17:47:58 +0000
Message-ID: <275947.rc1450754037@nixpkgs.nixlore.dev>
In-Reply-To: <275947.rc1450077925@nixpkgs.nixlore.dev>
References: <275947@nixpkgs.nixlore.dev> <275947.rc1450077925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275947#discussion_r1450754037
X-GitHub-Login: SomeoneSerge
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

CC @rrbutani
