From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update environment helpers in dockerTools docs, add fakeNss section
Date: Thu, 01 Feb 2024 08:53:44 +0000
Message-ID: <285223.rc1474044915@nixpkgs.nixlore.dev>
In-Reply-To: <285223.rc1472564737@nixpkgs.nixlore.dev>
References: <285223@nixpkgs.nixlore.dev> <285223.rc1472564737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285223#discussion_r1474044915
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -902,102 +902,192 @@ The `name` argument is the name of the derivation output, which defaults to `fro
> [...]
> +Most of these helpers are packages, which means you have to add them to the list of contents to be included in the image (this changes depending on the function you're using to build the image).
> +[](#ex-dockerTools-helpers-buildImage) and [](#ex-dockerTools-helpers-buildLayeredImage) show how to include these packages on `dockerTools` functions that build an image.
> +For more details on how that works, see the documentation for the function you're using.
>  
>  ### usrBinEnv {#sssec-pkgs-dockerTools-helpers-usrBinEnv}
>  
> -This provides the `env` utility at `/usr/bin/env`.
> +This provides the `env` utility at `/usr/bin/env` by linking to the `env` binary from the `coreutils` package.

I don't consider the manual as an interface that we commit to, but rather as a digest of the current state of the code (code should be free to change without the constraints of what the docs said before). However, I'm pretty sure some audience might interpret it as something we're committing to, so I'll reword this to prevent that interpretation.
