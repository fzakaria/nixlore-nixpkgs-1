From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qemu: fix static build
Date: Sat, 14 Sep 2024 17:59:25 +0000
Message-ID: <333923.rc1759783581@nixpkgs.nixlore.dev>
In-Reply-To: <333923.rc1759769077@nixpkgs.nixlore.dev>
References: <333923@nixpkgs.nixlore.dev> <333923.rc1759769077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333923#discussion_r1759783581
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -195,8 +206,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optional capstoneSupport "--enable-capstone"
>      ++ lib.optional (!pluginsSupport) "--disable-plugins"
>      ++ lib.optional (!enableBlobs) "--disable-install-blobs"
> -    ++ lib.optional userOnly "--disable-system"
> -    ++ lib.optional stdenv.hostPlatform.isStatic "--static";

otherwise meson cannot find libaio
