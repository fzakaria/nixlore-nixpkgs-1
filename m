From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcpelauncher-{client,ui-qt}: init at 1.1.2
Date: Sat, 14 Dec 2024 16:20:41 +0000
Message-ID: <365142.rc1885111598@nixpkgs.nixlore.dev>
In-Reply-To: <365142.patch.90267ec8ee7b@nixpkgs.nixlore.dev>
References: <365142@nixpkgs.nixlore.dev> <365142.patch.90267ec8ee7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365142#discussion_r1885111598
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcpelauncher-client/package.nix b/pkgs/by-name/mc/mcpelauncher-client/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +  cmakeFlags =
> +    [
> +      "-DUSE_OWN_CURL=OFF"
> +      "-DENABLE_DEV_PATHS=OFF"
> +      "-Wno-dev"
> +      "-DCMAKE_BUILD_TYPE=Release"
> +      "-DGAMEWINDOW_SYSTEM=GLFW"
> +      "-DUSE_SDL3_AUDIO=OFF"

Use `lib.cmakeBool`/`lib.cmakeFeature` (also, `CMAKE_BUILD_TYPE` should be set by default):
```suggestion
      "-Wno-dev"
      (lib.cmakeBool "USE_OWN_CURL" false)
      (lib.cmakeBool "ENABLE_DEV_PATHS" false)
      (lib.cmakeFeature "GAMEWINDOW_SYSTEM" "GLFW")
      (lib.cmakeBool "USE_SDL3_AUDIO" false)
```
