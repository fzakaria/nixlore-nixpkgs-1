From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sun, 05 May 2024 14:13:33 +0000
Message-ID: <290715.rc1590323892@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1590281212@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1590281212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1590323892
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +, nodePackages
> +, jq
> +, moreutils
> +, cacert
> +, makeSetupHook
> +}: let
> +  # The names of these attributes refer to the pnpm lockfile version
> +  pinnedVersions = {

i would say this name is fitting. after all, the contents of the attribute set *are* the pinned versions. the only issue here is the naming of the attributes, but that's explained in the above comment and i think would be made apparent when used in conjunction with functions that have the versions in their name
