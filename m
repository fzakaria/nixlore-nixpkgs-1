From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] tacentview: init at 1.0.46
Date: Fri, 01 Nov 2024 08:16:52 +0000
Message-ID: <341239.rc1825568494@nixpkgs.nixlore.dev>
In-Reply-To: <341239.patch.f4a439136b44@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev> <341239.patch.f4a439136b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239#discussion_r1825568494
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tacent/package.nix b/pkgs/by-name/ta/tacent/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  cmake,
> +  fetchFromGitHub,
> +  lib,
> +  ninja,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation rec {

Can you remove `rec` and use `finalAttrs` instead?
`rec` causes very unintuitive overriding semantics.
