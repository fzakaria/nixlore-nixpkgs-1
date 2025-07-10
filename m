From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 13:12:46 +0000
Message-ID: <402019.rc2197698659@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.109983a4dd15@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.109983a4dd15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197698659
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/ws-protocol/package.nix b/pkgs/by-name/ws/ws-protocol/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    nlohmann_json
> +    openssl
> +    zlib
> +  ];
> +
> +  sourceRoot = "${finalAttrs.src.name}/cpp/foxglove-websocket";
> +
> +  cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" true) ];

You know the drill


```suggestion
  cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" (!(stdenv.hostPlatform.isStatic))) ];
```
