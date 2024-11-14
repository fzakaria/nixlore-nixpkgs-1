From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panda3ds: init at 0.8.0-unstable-2024-11-12
Date: Thu, 14 Nov 2024 15:17:36 +0000
Message-ID: <355669.rc1842404154@nixpkgs.nixlore.dev>
In-Reply-To: <355669.patch.31eae88e3634@nixpkgs.nixlore.dev>
References: <355669@nixpkgs.nixlore.dev> <355669.patch.31eae88e3634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355669#discussion_r1842404154
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/panda3ds/package.nix b/pkgs/by-name/pa/panda3ds/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +  withOpenGL ? stdenv.hostPlatform.isLinux || withQtGui,
> +  withMetal ? stdenv.hostPlatform.isDarwin,
> +  withLuaJIT ? true,
> +  withQtGui ? false,
> +  withQtWayland ? false, # (broken)
> +  withDiscordRPC ? true,
> +  withRenderdoc ? false,
> +  sse4Support ? stdenv.hostPlatform.sse4_1Support,

Why is this an overridable parameter?
