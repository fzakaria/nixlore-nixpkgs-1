From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 10 Jun 2025 11:48:49 +0000
Message-ID: <406740.rc2137677006@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124346807@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124346807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2137677006
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/columnar.nix b/pkgs/development/cuda-modules/_cuda/db/columnar.nix
> @@ -0,0 +1,91 @@
> +let
> +  lib = import libPath;
> +  inherit (import ./nixpkgs_paths.nix) libPath;
> +  inherit (lib.types) attrsOf enum;
> +in
> +rec {
> +  unit = 1;

Turns out `enum [ [] ]` does not work. Replaced with `unit = true`
