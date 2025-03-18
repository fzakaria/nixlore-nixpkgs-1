From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: enable venus and DRM native context support
Date: Tue, 18 Mar 2025 17:14:11 +0000
Message-ID: <382283.rc2001555231@nixpkgs.nixlore.dev>
In-Reply-To: <382283.rc1999492089@nixpkgs.nixlore.dev>
References: <382283@nixpkgs.nixlore.dev> <382283.rc1999492089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382283#discussion_r2001555231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virglrenderer/package.nix b/pkgs/by-name/vi/virglrenderer/package.nix
> @@ -11,8 +11,12 @@
>    libX11,
>    libdrm,
>    libgbm,
> +  nativeContextSupport ? !stdenv.hostPlatform.isDarwin,

> So IMO it should be `nativeContextSupport ? stdenv.hostPlatform.isLinux`.

That is what I am hinting at, so we should probably change the condition to that.
