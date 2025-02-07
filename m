From: "oldshensheep" <oldshensheep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veracrypt: 1.26.18 -> 1.26.20, fix bug with system paths/sudo detection
Date: Fri, 07 Feb 2025 09:15:00 +0000
Message-ID: <377198.rc1946211724@nixpkgs.nixlore.dev>
In-Reply-To: <377198.patch.f97326d60554@nixpkgs.nixlore.dev>
References: <377198@nixpkgs.nixlore.dev> <377198.patch.f97326d60554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377198#discussion_r1946211724
X-GitHub-Login: oldshensheep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veracrypt/nix-system-paths.patch b/pkgs/by-name/ve/veracrypt/nix-system-paths.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/Platform/Unix/Process.cpp
> ++++ b/Platform/Unix/Process.cpp
> +@@ -52,7 +52,7 @@ namespace VeraCrypt
> + #elif TC_OPENBSD
> + 		const char* defaultDirs[] = {"/sbin", "/bin", "/usr/sbin", "/usr/bin", "/usr/X11R6/bin", "/usr/local/sbin", "/usr/local/bin"};
> + #else
> +-		const char* defaultDirs[] = {"/usr/local/sbin", "/usr/local/bin", "/usr/sbin", "/usr/bin", "/sbin", "/bin"};
> ++		const char* defaultDirs[] = {"/run/wrappers/bin", "/run/current-system/sw/bin", "~/.nix-profile/bin", "/nix/var/nix/profiles/default/bin", "/etc/profiles/per-user/$USER", "/usr/local/sbin", "/usr/local/bin", "/usr/sbin", "/usr/bin", "/sbin", "/bin"};

```suggestion
+		const char* defaultDirs[] = {"/run/wrappers/bin", "/run/current-system/sw/bin", "/nix/var/nix/profiles/default/bin", "/etc/profiles/per-user/$USER", "/usr/local/sbin", "/usr/local/bin", "/usr/sbin", "/usr/bin", "/sbin", "/bin"};
```

For security [^0], suggest removing `~/.nix-profile/bin`, as it is modifiable by the user.

[^0]: https://github.com/veracrypt/VeraCrypt/commit/2cca2e1dafa405addc3af8724baf8563f352ac1c
