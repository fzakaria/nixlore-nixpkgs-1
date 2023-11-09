From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vxl: enable tests
Date: Thu, 09 Nov 2023 15:00:47 +0000
Message-ID: <265892.rc1388133767@nixpkgs.nixlore.dev>
In-Reply-To: <265892.patch.a7b3b431e947@nixpkgs.nixlore.dev>
References: <265892@nixpkgs.nixlore.dev> <265892.patch.a7b3b431e947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265892#discussion_r1388133767
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vxl/default.nix b/pkgs/development/libraries/vxl/default.nix
> @@ -1,23 +1,52 @@
> [...]
> +  doCheck = true;
> +  # test failure on aarch64-linux; unknown reason:
> +  ctestArgs = lib.optionalString stdenv.isAarch64 "-E 'vgl_test_frustum_3d'";
> +  checkPhase = ''
> +    runHook preCheck
> +    ctest ${finalAttrs.ctestArgs}
> +    runHook postCheck
> +  '';

You may set `-DCMAKE_CTEST_ARGUMENTS=...` in `cmakeFlags` instead.
