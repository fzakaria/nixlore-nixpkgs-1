From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: reorganize files
Date: Mon, 06 May 2024 17:19:54 +0000
Message-ID: <309605.rc1591325907@nixpkgs.nixlore.dev>
In-Reply-To: <309605.patch.3d155494e45d@nixpkgs.nixlore.dev>
References: <309605@nixpkgs.nixlore.dev> <309605.patch.3d155494e45d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309605#discussion_r1591325907
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/default.nix b/pkgs/build-support/php/builders/default.nix
> @@ -0,0 +1,8 @@
> +{ callPackage, ... }:
> +{
> +  v1 = {
> +    buildComposerProject = callPackage ./v1/build-composer-project.nix { };
> +    mkComposerRepository = callPackage ./v1/build-composer-repository.nix { };
> +    composerHooks = callPackage ./v1/hooks { };

`callPackages` should import a file that contains a function that returns an attribute set of derivations.
