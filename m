From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: use epoch for layers and mtime
Date: Wed, 24 Jan 2024 13:11:14 +0000
Message-ID: <281443.rc1464893468@nixpkgs.nixlore.dev>
In-Reply-To: <281443.patch.cb9fe543b783@nixpkgs.nixlore.dev>
References: <281443@nixpkgs.nixlore.dev> <281443.patch.cb9fe543b783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281443#discussion_r1464893468
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -373,7 +373,7 @@ See [](#ex-dockerTools-buildLayeredImage-hello) to see how to do that.
>  # Building a layered Docker image
>  
>  The following package builds a layered Docker image that runs the `hello` executable from the `hello` package.
> -The Docker image will have name `hello` and tag `latest`.
> +The Docker image will have name `hello` and tag `latest`. The created image can have a current timestamp when setting the `created` parameter to "now" - this will only affect the image, not the individual layers.

This is not the place to add this information. The `buildLayeredImage` section is a thin wrapper for the `streamLayeredImage` section, which is where you should add the extra sentence instead.

Adding this information either in the general area for `streamLayeredImage` (the content before the "Inputs" subheading) or in the documentation of the `created` attribute seems fine to me.

Also, when moving the text, please make sure you put one sentence per line to make it easier to review documentation. See https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#documentation-conventions
