From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] addDriverRunpath: init
Date: Thu, 30 Nov 2023 01:01:25 +0000
Message-ID: <269475.rc1410037568@nixpkgs.nixlore.dev>
In-Reply-To: <269475.rc1404740902@nixpkgs.nixlore.dev>
References: <269475@nixpkgs.nixlore.dev> <269475.rc1404740902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269475#discussion_r1410037568
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/add-driver-runpath/default.nix b/pkgs/build-support/add-driver-runpath/default.nix
> @@ -0,0 +1,14 @@
> +{ lib, stdenv }:
> +
> +stdenv.mkDerivation {
> +  name = "add-driver-runpath";
> +
> +  # Named "opengl-driver" for legacy reasons, but it is the path to
> +  # hardware drivers installed by NixOS

That was me, but as mentioned in https://github.com/NixOS/rfcs/pull/121#issuecomment-1284106525. `/run/opengl-drivers/` is now kind of hardcoded in a bunch of places outside of nixpkgs.

My main goal with this change to lower Nixpkgs' "weirdness budget".
