From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel_7: 7.1.0 -> 7.1.2
Date: Fri, 24 May 2024 13:00:50 +0000
Message-ID: <314279.rc1613449108@nixpkgs.nixlore.dev>
In-Reply-To: <314279.patch.06ec8f8544da@nixpkgs.nixlore.dev>
References: <314279@nixpkgs.nixlore.dev> <314279.patch.06ec8f8544da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314279#discussion_r1613449108
X-GitHub-Login: malt3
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

I'm not sure about the naming "foldl..." here. Also, this looks a bit verbose. Suggestions welcome.
