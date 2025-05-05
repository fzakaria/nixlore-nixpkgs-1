From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Mon, 05 May 2025 13:02:13 +0000
Message-ID: <403862.rc2073406746@nixpkgs.nixlore.dev>
In-Reply-To: <403862.rc2072626252@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev> <403862.rc2072626252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#discussion_r2073406746
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sobjectizer/package.nix b/pkgs/by-name/so/sobjectizer/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    (lib.cmakeBool "SOBJECTIZER_BUILD_SHARED" withShared)
> +    (lib.cmakeBool "BUILD_EXAMPLES" buildExamples)
> +    (lib.cmakeBool "BUILD_TESTS" buildTests)
> +    (lib.cmakeBool "BUILD_ALL" buildAll)
> +  ];
> +
> +  doCheck = buildTests || buildAll;
> +

```diff
-  # static and shared are both required for tests building.
-  doCheck = withStatic && withShared;
+  # The tests require the shared library thanks to the patch.
+  doCheck = withShared;
```

`passthru` won't be needed. Tests now run by default.
