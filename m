From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic-term: refactor
Date: Fri, 07 Mar 2025 07:04:12 +0000
Message-ID: <387686.rc1984556171@nixpkgs.nixlore.dev>
In-Reply-To: <387686.rc1984463587@nixpkgs.nixlore.dev>
References: <387686@nixpkgs.nixlore.dev> <387686.rc1984463587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387686#discussion_r1984556171
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
> @@ -33,31 +28,25 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  env.VERGEN_GIT_SHA = src.rev;
> -
> -  postPatch = ''
> -    substituteInPlace justfile --replace-fail '#!/usr/bin/env' "#!$(command -v env)"
> -  '';
> +  env = {
> +    VERGEN_GIT_COMMIT_DATE = "2025-02-21";
> +    VERGEN_GIT_SHA = finalAttrs.src.tag;

> If I understand correctly it will not be required by in the future?

It won't be necessary in the future (probably). Once the core COSMIC applications switch to using libcosmic's about widget, which produces a far superior about page without relying on vergen variables, it won't need those variables anymore. For example, you can see how Forecast implements this in its [src/app.rs](https://github.com/cosmic-utils/forecast/blob/e46476010d89c69ae00c781e570d513f0f943b54/src/app.rs#L218-L231). The result is an about page like this:

![image](https://github.com/user-attachments/assets/0f997ca6-4bb3-4bcd-adec-83a7903e6781)

For COSMIC applications that haven't been updated to use it yet, it will continue to use vergen variables by manually building the about page rather than relying on the widget.

> Could the setup hook read the `$SOURCE_DATE_EPOCH`?

We could stop manually setting these values and let `libcosmicAppHook` default to `$SOURCE_DATE_EPOCH`, but there’s little benefit to doing so since updating the commit date manually is straightforward.
