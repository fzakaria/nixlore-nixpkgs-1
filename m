From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [release-24.11] Firefox: 135.0.1 -> 136.0, 128.7.0esr -> 128.8.0esr
Date: Wed, 05 Mar 2025 08:47:39 +0000
Message-ID: <387145.rc1980950349@nixpkgs.nixlore.dev>
In-Reply-To: <387145.patch.f6eac4d3868e@nixpkgs.nixlore.dev>
References: <387145@nixpkgs.nixlore.dev> <387145.patch.f6eac4d3868e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387145#discussion_r1980950349
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -453,7 +454,6 @@ buildStdenv.mkDerivation {
>      libGLU
>      libevent
>      libjpeg
> -    libpng

If `--with-system-png` is conditional, perhaps we'd better keep `libpng` also explicitly conditional?  Configure phases seem to pass, most likely thanks to propagation of dependencies, but I'd think it's better not to rely on that here.
