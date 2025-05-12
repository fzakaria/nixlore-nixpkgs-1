From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpr: init at 1.11.0
Date: Mon, 12 May 2025 15:36:28 +0000
Message-ID: <393020.rc2084959794@nixpkgs.nixlore.dev>
In-Reply-To: <393020.patch.7304146d6c9d@nixpkgs.nixlore.dev>
References: <393020@nixpkgs.nixlore.dev> <393020.patch.7304146d6c9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393020#discussion_r2084959794
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpr/package.nix b/pkgs/by-name/cp/cpr/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  cmakeFlags = [
> +    # NOTE: Does not build with CPPCHECK
> +    # (lib.cmakeBool "CPR_ENABLE_CPPCHECK" true)
> +    (lib.cmakeBool "CPR_BUILD_TEST" true)
> +    (lib.cmakeBool "CURL_ZLIB" false)
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
> +    (lib.cmakeBool "CPR_USE_SYSTEM_CURL" true)
> +    (lib.cmakeFeature "CMAKE_BUILD_TYPE=Release" "Release")

```suggestion
    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
```
