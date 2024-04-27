From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.libcxx: include libcxxabi within libcxx
Date: Sat, 27 Apr 2024 15:54:42 +0000
Message-ID: <307184.rc1581850910@nixpkgs.nixlore.dev>
In-Reply-To: <307184.patch.767598a9fef9@nixpkgs.nixlore.dev>
References: <307184@nixpkgs.nixlore.dev> <307184.patch.767598a9fef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307184#discussion_r1581850910
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cc-wrapper/default.nix b/pkgs/test/cc-wrapper/default.nix
> @@ -46,6 +46,17 @@ in stdenv.mkDerivation {
>        $READELF -d ./atomics.so | grep libatomic.so && echo "ok" >&2 || echo "failed" >&2
>      ''}
>  
> +    # Test that linking libc++ works, and statically.
> +    ${lib.optionalString isCxx ''

Is this the right condition? we need to make sure we're using `libc++` not `libstdc++` or whatever.
