From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ws-protocol: init at 1.4.0
Date: Sat, 26 Apr 2025 10:19:43 +0000
Message-ID: <393027.rc2061251926@nixpkgs.nixlore.dev>
In-Reply-To: <393027.rc2061091626@nixpkgs.nixlore.dev>
References: <393027@nixpkgs.nixlore.dev> <393027.rc2061091626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393027#discussion_r2061251926
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/ws-protocol/package.nix b/pkgs/by-name/ws/ws-protocol/package.nix
> @@ -0,0 +1,107 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  pkg-config,
> +  boost186,

Hm, the `boost186` is used here as I'm attempting to package `depthai-core`.

https://github.com/phodina/depthai-nix/

That's what actually needs that. Therefore this package should not have it pinned and the definition shall be then overridden in the dependent package.
