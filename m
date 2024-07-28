From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: improve gcc compatibility
Date: Sun, 28 Jul 2024 03:43:32 +0000
Message-ID: <330316.rc1694053668@nixpkgs.nixlore.dev>
In-Reply-To: <330316@nixpkgs.nixlore.dev>
References: <330316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330316#discussion_r1694053668
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -157,6 +158,11 @@ stdenv.mkDerivation (rec {
>          end
>      MRI
>      fi
> +  ''
> +  + lib.optionalString doFakeLibstdcxx ''
> +    ln -s $out/lib/libc++.so $out/lib/libstdc++.so

does this need the libstdc++.so.6 variants?
