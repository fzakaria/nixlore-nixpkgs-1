From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Sat, 03 May 2025 20:23:30 +0000
Message-ID: <401753.rc2072460143@nixpkgs.nixlore.dev>
In-Reply-To: <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2072460143
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "gazebosim";
> +    repo = "gz-math";
> +    tag = "gz-math${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
> +    hash = "sha256-E7u3EtpqNLvcqI5ycezwwAlbVHM3JdqeyLFWYlEaOYo=";
> +  };
> +

```diff
+ postPatch =
+     # Remove vendored pybind11 and gtest, use nixpkgs' versions instead.
+     ''
+     rm -r src/python_pybind11
+     substituteInPlace src/CMakeLists.txt --replace-fail \
+         "add_subdirectory(python_pybind11)" "# add_subdirectory(python_pybind11)"
+ 
+     rm -r test/gtest_vendor
+     substituteInPlace test/CMakeLists.txt --replace-fail \
+         "add_subdirectory(gtest_vendor)" "# add_subdirectory(gtest_vendor)"
+ '';
```
