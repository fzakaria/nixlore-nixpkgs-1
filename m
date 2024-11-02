From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] tacentview: init at 1.0.46
Date: Sat, 02 Nov 2024 15:34:32 +0000
Message-ID: <341239.rc1826589632@nixpkgs.nixlore.dev>
In-Reply-To: <341239.rc1825568494@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev> <341239.rc1825568494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239#discussion_r1826589632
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

The usage of rec like this causes several issues when using overrideAttrs on the derivation, so I think it's better to avoid introducing new instances of this pattern, and instead use finalAttrs. I agree it's not necessarily blocking, but especially for new packages I think we should aim to not perpetuate these historic footguns.
