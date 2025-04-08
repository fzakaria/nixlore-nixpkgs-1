From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] gitlab-runner: Add main program, version check hook, and Nix update script. Fix Darwin builds.
Date: Tue, 08 Apr 2025 22:23:28 +0000
Message-ID: <397226.rc2034114196@nixpkgs.nixlore.dev>
In-Reply-To: <397226.patch.3d787f5bee8b@nixpkgs.nixlore.dev>
References: <397226@nixpkgs.nixlore.dev> <397226.patch.3d787f5bee8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397226#discussion_r2034114196
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
> @@ -1,80 +1,103 @@
> [...]
>  }:
>  
> -let
> -  version = "17.2.0";
> -in
> -buildGoModule rec {
> -  inherit version;
> +buildGoModule (finalAttrs: {

I think that the `finalAttrs` pattern has not (yet?) been backported for `buildGoModule`.

I know that it has been successfully backported for `buildRustPackage` though, so it might be feasible to do it for Go too.
