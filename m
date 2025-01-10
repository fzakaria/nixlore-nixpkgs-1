From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: init at 2025.1
Date: Fri, 10 Jan 2025 00:12:50 +0000
Message-ID: <303865.rc1909608676@nixpkgs.nixlore.dev>
In-Reply-To: <303865.rc1909435911@nixpkgs.nixlore.dev>
References: <303865@nixpkgs.nixlore.dev> <303865.rc1909435911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303865#discussion_r1909608676
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +        --replace-fail "SOURCE_GIT_VERSION" "${finalAttrs.version}"
> +
> +      mkdir -p $out/Applications/SourceGit.app/Contents/MacOS
> +      ln -s $out/bin/SourceGit $out/Applications/SourceGit.app/Contents/MacOS/SourceGit
> +    '';
> +
> +  meta = {
> +    changelog = "https://github.com/sourcegit-scm/sourcegit/releases/tag/${finalAttrs.src.tag}";

Yeah, working fixed-point packages is a bit annoying, especially when dealing with FOD hashes not being invalidated (because of the default `name = "source"`).

I don't know how much fixed-point packages worsen the eval performance, but I like them otherwise.

The main issue is that we are in a state inbetween totally fixed-point package definitions and (mostly) static package definitions. And new packages are being written in both styles every day.

It doesn't help that most wrappers for mkDerivation ATM don't support passing in a fixed-point attrset.
