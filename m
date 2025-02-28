From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] megasync: 5.6.1.0 -> 5.7.1.0
Date: Fri, 28 Feb 2025 21:34:41 +0000
Message-ID: <377302.rc1976033541@nixpkgs.nixlore.dev>
In-Reply-To: <377302.patch.6686f92e1a98@nixpkgs.nixlore.dev>
References: <377302@nixpkgs.nixlore.dev> <377302.patch.6686f92e1a98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377302#discussion_r1976033541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megasync/megasync-disable-isolated-gfx.patch b/pkgs/applications/misc/megasync/megasync-disable-isolated-gfx.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/cmake/modules/desktopapp_options.cmake
> ++++ b/cmake/modules/desktopapp_options.cmake
> +@@ -27,7 +27,7 @@ if (ENABLE_DESKTOP_APP)
> +     set(USE_LIBUV ON) # Used by the Qt Desktop App: Includes the library and turns on internal web and ftp server functionality in the SDK.
> +     set(ENABLE_LOG_PERFORMANCE ON)
> +     set(ENABLE_QT_BINDINGS ON)
> +-    set(ENABLE_ISOLATED_GFX ON)
> ++    set(ENABLE_ISOLATED_GFX OFF)

We should use substituteInPlace with --replace-fail instead
