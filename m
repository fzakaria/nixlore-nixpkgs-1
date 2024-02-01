From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: update dockerTools.exportImage content and use doc conventions
Date: Thu, 01 Feb 2024 10:42:21 +0000
Message-ID: <283392.rc1474224350@nixpkgs.nixlore.dev>
In-Reply-To: <283392.rc1473443468@nixpkgs.nixlore.dev>
References: <283392@nixpkgs.nixlore.dev> <283392.rc1473443468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283392#discussion_r1474224350
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -767,25 +767,212 @@ $ nix-prefetch-docker --image-name mysql --image-tag 5 --final-image-name eu.gcr
>  
>  ## exportImage {#ssec-pkgs-dockerTools-exportImage}
>  
> -This function is analogous to the `docker export` command, in that it can be used to flatten a Docker image that contains multiple layers. It is in fact the result of the merge of all the layers of the image. As such, the result is suitable for being imported in Docker with `docker import`.
> +This function is similar to the `docker container export` command, which means it can be used to export an image's filesystem as an uncompressed tarball archive.
> +The difference is that `docker container export` is applied to containers, but `dockerTools.exportImage` applies to Docker images.

It is actually more similar to `docker container export`. `docker image save` outputs a tarball which "contains all parent layers, and all tags + versions, or specified repo:tag, for each argument provided." ([source](https://docs.docker.com/engine/reference/commandline/image_save/)).

`dockerTools.exportImage` only cares about the filesystem.
