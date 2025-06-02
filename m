From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pd-else: init at 1.0-rc13
Date: Mon, 02 Jun 2025 04:34:50 +0000
Message-ID: <413095.rc2120023262@nixpkgs.nixlore.dev>
In-Reply-To: <413095.patch.72e4f67a3811@nixpkgs.nixlore.dev>
References: <413095@nixpkgs.nixlore.dev> <413095.patch.72e4f67a3811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413095#discussion_r2120023262
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pd-else/package.nix b/pkgs/by-name/pd/pd-else/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +      --replace-fail 'target_link_libraries(sfinfo PRIVATE ffmpeg)' 'target_link_libraries(sfinfo PRIVATE avformat avcodec avutil swresample z)'
> +  '';
> +
> +  cmakeFlags = [
> +    "-DCMAKE_C_FLAGS=-I${puredata}/include/pd"
> +    "-DCMAKE_CXX_FLAGS=-I${puredata}/include/pd"
> +    "-DUSE_LTO=ON"
> +    "-DOPENSSL_CRYPTO_LIBRARY=${openssl.out}/lib/libcrypto.so"

```suggestion
    "-DOPENSSL_CRYPTO_LIBRARY=${lib.getLib openssl}/lib/libcrypto.so"
```
