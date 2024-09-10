From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: init addTmateBreakpoint
Date: Tue, 10 Sep 2024 11:53:39 +0000
Message-ID: <334924.rc1751805352@nixpkgs.nixlore.dev>
In-Reply-To: <334924.rc1749381312@nixpkgs.nixlore.dev>
References: <334924@nixpkgs.nixlore.dev> <334924.rc1749381312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334924#discussion_r1751805352
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -110,7 +110,7 @@ let
>        inherit lib;
>        inherit (self) config;
>        inherit (self) runtimeShell stdenv stdenvNoCC;
> -      inherit (self.pkgsBuildHost) jq shellcheck-minimal;
> +      inherit (self.pkgsBuildHost) jq shellcheck-minimal unixtools tmate;

Because in order to provide `unixtools` and `tmate` to `trivial-builders.nix` so that we can put the `addTmateBreakpoint` function in there. Though as @roberth says, `trivial-builders.nix` may not be the correct location for this to reside.
