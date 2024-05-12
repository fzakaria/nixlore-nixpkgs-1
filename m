From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sun, 12 May 2024 17:49:19 +0000
Message-ID: <290715.rc1597682901@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1597682901
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +  # fetchPnpmDeps can produce slightly different outputs depending on
> +  # the pnpm version that's being used. In order to minimze
> +  # mismatched FOD hashes, we pin pnpm to a version. As newer
> +  # lockfile versions will require newer pnpm versions, we will need
> +  # to add more versions of this helper function in the future
> +  pnpmVersions = [
> +    (nodePackages.pnpm.overrideAttrs {

Please don't use `nodePackages` but package pnpm separately.
