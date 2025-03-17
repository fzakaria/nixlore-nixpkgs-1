From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: enable venus and DRM native context support
Date: Mon, 17 Mar 2025 20:03:25 +0000
Message-ID: <382283.rc1999526763@nixpkgs.nixlore.dev>
In-Reply-To: <382283.rc1999492089@nixpkgs.nixlore.dev>
References: <382283@nixpkgs.nixlore.dev> <382283.rc1999492089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382283#discussion_r1999526763
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virglrenderer/package.nix b/pkgs/by-name/vi/virglrenderer/package.nix
> @@ -11,8 +11,12 @@
>    libX11,
>    libdrm,
>    libgbm,
> +  nativeContextSupport ? !stdenv.hostPlatform.isDarwin,

I think native context is very linux specific, since it basically forwards the drm uapi. So IMO it should be `nativeContextSupport ? stdenv.hostPlatform.isLinux`.

Venus only depends on vulkan on the host AFAIK, so in theory if there is vulkan support then it could work? (But isn't MacOS Metal only?)
