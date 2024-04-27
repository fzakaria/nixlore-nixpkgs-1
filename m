From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.libcxx: include libcxxabi within libcxx
Date: Sat, 27 Apr 2024 16:37:37 +0000
Message-ID: <307184.rc1581856283@nixpkgs.nixlore.dev>
In-Reply-To: <307184.rc1581850910@nixpkgs.nixlore.dev>
References: <307184@nixpkgs.nixlore.dev> <307184.rc1581850910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307184#discussion_r1581856283
X-GitHub-Login: pwaller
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

Good spot, but I think the condition is actually the correct one from how isCxx is currently defined; it actually is asking if it's libcxx. For libstdc++ environments, `stdenv.cc.libcxx` is null:

https://github.com/NixOS/nixpkgs/blob/32f0167ef1422bfee3f1ee4576d5d992a489d24e/pkgs/test/cc-wrapper/default.nix#L12
