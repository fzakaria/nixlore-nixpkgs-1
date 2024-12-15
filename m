From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcpelauncher-{client,ui-qt}: init at 1.1.2
Date: Sun, 15 Dec 2024 08:18:38 +0000
Message-ID: <365142.rc1885548876@nixpkgs.nixlore.dev>
In-Reply-To: <365142.patch.90267ec8ee7b@nixpkgs.nixlore.dev>
References: <365142@nixpkgs.nixlore.dev> <365142.patch.90267ec8ee7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365142#discussion_r1885548876
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcpelauncher-client/package.nix b/pkgs/by-name/mc/mcpelauncher-client/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    ))
> +    (lib.cmakeBool "USE_OWN_CURL" false)
> +    (lib.cmakeBool "ENABLE_DEV_PATHS" false)
> +    (lib.cmakeFeature "GAMEWINDOW_SYSTEM" "GLFW")
> +    (lib.cmakeBool "USE_SDL3_AUDIO" false)
> +    (lib.cmakeBool "BUILD_WEBVIEW" withQtWebview)
> +    (lib.cmakeBool "XAL_WEBVIEW_USE_CLI" (!withQtWebview))
> +    (lib.cmakeBool "XAL_WEBVIEW_USE_QT=OFF" withQtWebview)

Is this what you mean? Or something else?
```suggestion
    (lib.cmakeBool "XAL_WEBVIEW_USE_QT" false)
```
