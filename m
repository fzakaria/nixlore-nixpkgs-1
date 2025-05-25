From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] task-master-ai: init at 0.15.0
Date: Sun, 25 May 2025 15:34:14 +0000
Message-ID: <410826.rc2106235249@nixpkgs.nixlore.dev>
In-Reply-To: <410826.patch.9a8b214c68b1@nixpkgs.nixlore.dev>
References: <410826@nixpkgs.nixlore.dev> <410826.patch.9a8b214c68b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410826#discussion_r2106235249
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/task-master-ai/package.nix b/pkgs/by-name/ta/task-master-ai/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +buildNpmPackage rec {

We recommend using `finalAttrs` for builders that supports it, due to the many quirks that using `rec` can have. See:
- #315337
