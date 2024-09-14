From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qemu: fix static build
Date: Sat, 14 Sep 2024 18:34:34 +0000
Message-ID: <333923.rc1759787989@nixpkgs.nixlore.dev>
In-Reply-To: <333923.rc1759769077@nixpkgs.nixlore.dev>
References: <333923@nixpkgs.nixlore.dev> <333923.rc1759769077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333923#discussion_r1759787989
X-GitHub-Login: alyssais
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

Why not?

I suspect that this might be the reason for the pam thing not being propagated — if Meson isn't told to do a static build, it won't ask pkg-config for private dependencies.
