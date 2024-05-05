From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppsspp: refactor
Date: Sun, 05 May 2024 16:21:30 +0000
Message-ID: <304863.rc1590350486@nixpkgs.nixlore.dev>
In-Reply-To: <304863.rc1590278824@nixpkgs.nixlore.dev>
References: <304863@nixpkgs.nixlore.dev> <304863.rc1590278824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304863#discussion_r1590350486
X-GitHub-Login: AndersonTorres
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

I am not understanding your point.
When `useSystemFfmpeg` is set as true, it picks the FFMPEG from system - namely, the Nixpkgs one.
When `useSystemFfmpeg` is set as false, it picks the one provided by PPSSPP source code.
