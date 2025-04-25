From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: fix cross build
Date: Fri, 25 Apr 2025 10:17:50 +0000
Message-ID: <401554.rc2059970911@nixpkgs.nixlore.dev>
In-Reply-To: <401554.patch.a9129be240bc@nixpkgs.nixlore.dev>
References: <401554@nixpkgs.nixlore.dev> <401554.patch.a9129be240bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401554#discussion_r2059970911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
> @@ -186,7 +186,6 @@ stdenv.mkDerivation (finalAttrs: {
>      # Only the headers are used from these packages
>      # The corresponding libraries are loaded at runtime from the app's runpath
>      ++ lib.optional x11Support libX11
> -    ++ lib.optional waylandSupport wayland

Should we set strictDeps?
