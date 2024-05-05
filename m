From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppsspp: refactor
Date: Sun, 05 May 2024 10:58:44 +0000
Message-ID: <304863.rc1590278824@nixpkgs.nixlore.dev>
In-Reply-To: <304863.patch.5236254119b8@nixpkgs.nixlore.dev>
References: <304863@nixpkgs.nixlore.dev> <304863.patch.5236254119b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304863#discussion_r1590278824
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pp/ppsspp/package.nix b/pkgs/by-name/pp/ppsspp/package.nix
> @@ -1,25 +1,29 @@
> [...]
> +  vulkan-loader,
> +  wayland,
> +  zlib,
> +
> +  enableQt ? false,
> +  enableVulkan ? true,
> +  forceWayland ? false,
> +  useSystemFfmpeg? false,

I know that we generally prefer to use system libraries, but I would set this to `true` as default considering that the non-bundled `ffmpeg` is causing issues.
