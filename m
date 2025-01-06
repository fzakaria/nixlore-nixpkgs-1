From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Mon, 06 Jan 2025 22:15:38 +0000
Message-ID: <369283.rc1904692099@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1903352133@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1903352133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1904692099
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/typst-packages/cetz.nix b/pkgs/development/typst-packages/cetz.nix
> @@ -0,0 +1,47 @@
> [...]
> +  buildPhase = ''
> +    export BUILD_DIR=$(mktemp -d)
> +    just install $BUILD_DIR
> +  '';
> +
> +  preInstall = ''
> +    rm -rf *
> +    cp -r $BUILD_DIR/cetz/0.2.2/* .

There are a couple of things

1. Not all typst packages need to be generated from their source. If the package source is the typst package, they only need to be moved to the right location where `typst-env` assumes. `buildTypstPackage`, IMO, eases this process. In other words, trivial typst packages do not need to write their own install phase and understand the assumption that `typst-env` makes.
2. We want to seamlessly integrate nix into the compiling process of a Typst document. A Typst document can rely on two types of packages: one from the Typst universe (preview), and another is customized package (local). The Typst compiler, by design, understands packages from the Typst universe (it knows where to fetch the preview packages as long as if it has access to the Internet). As for local packages, Typst compiler shouldn't, and cannot, understand where to fetch, so it relies on the user to provide the source of local packages in a known place for the compiler to fetch. With that being said, when building Typst documents in nix, the Typst compiler _should_ know the preview packages _but cannot_ know since it doesn't have the access to the network (there's an alternative approach, will mention later). This is why we want to install the package to the `preview` directory to give Typst compiler this part of knowledge before the restricted (no network) build process. For the local packages, as mentioned earlier, the Typst compiler doesn't have the knowledge of where to fetch the source of local packages. This implies that the user _must_ know where to fetch or what is the source. In other words, it is reasonable to leave the installation of local packages purely to the user.

> This sounds like it might break ad-hoc package downloads https://github.com/typst/packages?tab=readme-ov-file#downloads

I believe my second point has answered this. Please let me know where doesn't make sense to you. This is all written in rush, so sorry in advance. Also, an alternative approach is to let Nix automatically fetch packages dependency of the target Typst document and wrap them into a derivation (e.g., Rust cargo builder, or Scala SBT builder). Thing is, the Typst compiler doesn't have a lock file (as the one used by the cargo builder for Rust), meaning that it is going to face the same issue of the SBT builder --- building twice and use the first build to retrieve the hash of all dependent packages. Alternatively, declaratively writing down required packages (the approach used in this PR) has a different issue --- nested dependency requires users to define all required packages in a single location, which can be extremely troublesome. To fix it, which is not yet to be implemented, we need to propagate dependencies from packages to the `typst-env`, which should be easy to implement.
