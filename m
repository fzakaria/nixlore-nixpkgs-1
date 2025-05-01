From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustHelloWorld: init at 0.1.0
Date: Thu, 01 May 2025 09:08:57 +0000
Message-ID: <403246.rc2070023768@nixpkgs.nixlore.dev>
In-Reply-To: <403246.patch.c6df874c6037@nixpkgs.nixlore.dev>
References: <403246@nixpkgs.nixlore.dev> <403246.patch.c6df874c6037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403246#discussion_r2070023768
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rust-hello-world/default.nix b/pkgs/tools/misc/rust-hello-world/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, rustPlatform, fetchgit }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "rustHelloWorld";
> +  version = "0.1.0";
> +
> +  src = fetchgit {

`fetchFromGitea` is preferred over just a regular `fetchGit`. git forge specific fetchers will fetch tarballs, which is faster and less strain on infra, both for codeberg and nix.
