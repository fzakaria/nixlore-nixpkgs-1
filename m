From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: enable venus and DRM native context support
Date: Tue, 18 Mar 2025 04:53:43 +0000
Message-ID: <382283.rc2000196765@nixpkgs.nixlore.dev>
In-Reply-To: <382283.rc1999492089@nixpkgs.nixlore.dev>
References: <382283@nixpkgs.nixlore.dev> <382283.rc1999492089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382283#discussion_r2000196765
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virglrenderer/package.nix b/pkgs/by-name/vi/virglrenderer/package.nix
> @@ -11,8 +11,12 @@
>    libX11,
>    libdrm,
>    libgbm,
> +  nativeContextSupport ? !stdenv.hostPlatform.isDarwin,

Both depend on `libdrm`, which is not available on Darwin.
