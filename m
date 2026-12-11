From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] innoextract: modernize, change source, adopt
Date: Fri, 11 Dec 2026 21:22:52 +0000
Message-ID: <600909.rc4894103217@nixpkgs.nixlore.dev>
In-Reply-To: <600909.patch.32af30e3a705@nixpkgs.nixlore.dev>
References: <600909@nixpkgs.nixlore.dev> <600909.patch.32af30e3a705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600909#discussion_r4894103217
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211212252.e3LnDbv1xg83eZPWV79ujFUdjGWo7ES5npbSuXLcaMw@z>

> diff --git a/pkgs/by-name/in/innoextract/package.nix b/pkgs/by-name/in/innoextract/package.nix
> @@ -2,64 +2,73 @@
> [...]
>  
> -  cmakeFlags = [ (lib.cmakeFeature "USE_LD" "mold") ];
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_DECRYPTION" true)
> +    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
> +    (lib.cmakeBool "USE_LZMA" true)
> +    (lib.cmakeFeature "USE_LD" "mold")
> +    (lib.cmakeFeature "WITH_CONV" "iconv")

Let's also set `STRICT_USE`, otherwise it would silently fallback to the builtin implementation.
