From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel_7: 7.1.0 -> 7.1.2
Date: Mon, 03 Jun 2024 11:32:47 +0000
Message-ID: <314279.rc1624265668@nixpkgs.nixlore.dev>
In-Reply-To: <314279.rc1613449108@nixpkgs.nixlore.dev>
References: <314279@nixpkgs.nixlore.dev> <314279.rc1613449108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314279#discussion_r1624265668
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/bazel-repository-cache.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/bazel-repository-cache.nix
> @@ -94,15 +132,21 @@ let
> [...]
> -      && f attrs.name
> +      && f name
>      then addSources acc
>      else acc;
>  
>    requiredSourcePredicate = n: requiredDepNamePredicate (sanitize n);
> -  requiredDeps = foldlJSON (extract_source requiredSourcePredicate) { } modules;
> +  requiredDeps = foldlModuleDepGraph (extract_source requiredSourcePredicate) { } modules // foldlGeneratedRepoSpecs (extract_source requiredSourcePredicate) { } modules;

Yes, parsing twice is not ideal, but parsing at all may not survive 7.2.0, so good enough for now.
