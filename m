From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] outfly: init at v0.14.0
Date: Wed, 23 Oct 2024 08:20:06 +0000
Message-ID: <337116.rc1812160680@nixpkgs.nixlore.dev>
In-Reply-To: <337116.patch.19cc9e9ad205@nixpkgs.nixlore.dev>
References: <337116@nixpkgs.nixlore.dev> <337116.patch.19cc9e9ad205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337116#discussion_r1812160680
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outfly/package.nix b/pkgs/by-name/ou/outfly/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  lib,
> +  fetchFromGitea,
> +  buildType ? "release",
> +  platform ? "linux",
> +  enableWayland ? true,
> +  enableXorg ? true,
> +  enableOpenGL ? true,
> +  enableVulkan ? true,

Do we need options for these? We should probably just include both OpenGL and Vulkan support unconditionally, and perhaps condition X11/Wayland support on `!stdenv.hostPlatform.isDarwin` (if the package works on macOS). Or does the software not support building support for both X11 and Wayland simultaneously?
