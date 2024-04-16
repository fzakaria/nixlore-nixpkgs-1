From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thc-secure-delete: init at 3.1.1
Date: Tue, 16 Apr 2024 23:19:35 +0000
Message-ID: <302269.rc1568032235@nixpkgs.nixlore.dev>
In-Reply-To: <302269.rc1568028151@nixpkgs.nixlore.dev>
References: <302269@nixpkgs.nixlore.dev> <302269.rc1568028151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302269#discussion_r1568032235
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thc-secure-delete/package.nix b/pkgs/by-name/th/thc-secure-delete/package.nix
> @@ -0,0 +1,46 @@
> +{ lib
> +, stdenvNoCC # x86_64-darwin and aarch64-darwin cant find C compiler
> +, fetchFromGitHub
> +, pkg-config
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {

using gccStdenv to prevent build failure when looking for gcc during compilation.
