From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Mon, 05 May 2025 13:09:03 +0000
Message-ID: <403862.rc2073419339@nixpkgs.nixlore.dev>
In-Reply-To: <403862.patch.2c503c36992b@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev> <403862.patch.2c503c36992b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#discussion_r2073419339
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sobjectizer/package.nix b/pkgs/by-name/so/sobjectizer/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "SOBJECTIZER_BUILD_STATIC" withStatic)
> +    (lib.cmakeBool "SOBJECTIZER_BUILD_SHARED" withShared)
> +    (lib.cmakeBool "BUILD_EXAMPLES" buildExamples)
> +    (lib.cmakeBool "BUILD_TESTS" buildTests)
> +    (lib.cmakeBool "BUILD_ALL" buildAll)
> +  ];

```nix
cmakeFlags = [
  (lib.cmakeBool "SOBJECTIZER_BUILD_STATIC" withStatic)
  (lib.cmakeBool "SOBJECTIZER_BUILD_SHARED" withShared)
  (lib.cmakeBool "BUILD_EXAMPLES" (buildExamples && withStatic))
  (lib.cmakeBool "BUILD_TESTS" (finalAttrs.doCheck && withShared))
];
```

The examples require the static library, but, when applying the patch, the tests do not.
