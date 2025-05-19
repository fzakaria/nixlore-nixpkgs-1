From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Mon, 19 May 2025 14:37:54 +0000
Message-ID: <406531.rc2095866697@nixpkgs.nixlore.dev>
In-Reply-To: <406531.rc2092013964@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.rc2092013964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2095866697
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/lib/default.nix b/pkgs/development/cuda-modules/lib/default.nix
> @@ -0,0 +1,13 @@
> +let
> +  lib = import ../../../../lib;
> +in
> +lib.fixedPoints.makeExtensible (final: {

I meant the top-level lambda args ("auto-called" as in nix-build/nix-shell applying `{}` to lambdas).

Basically, the question is, do we benefit from import cache in case of `{ foobar ? ... }:`, or only in case of `let foobar = ...; in`?
