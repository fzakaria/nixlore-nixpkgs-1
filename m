From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: improve documentation for writeText* functions
Date: Fri, 29 Dec 2023 15:03:55 +0000
Message-ID: <277171.rc1438293627@nixpkgs.nixlore.dev>
In-Reply-To: <277171.patch.1067c4fff12b@nixpkgs.nixlore.dev>
References: <277171@nixpkgs.nixlore.dev> <277171.patch.1067c4fff12b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277171#discussion_r1438293627
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -60,9 +60,57 @@ This sets [`allowSubstitutes` to `false`](https://nixos.org/nix/manual/#adv-attr
> [...]
> +  # Defaults to "", which will write the file directly to the derivation's output path.
> +  # Any parent directories will be created automatically.
> +  destination = "some/subpath/my-cool-script";
> +
> +  # (Optional) Commands to run after generating the file, e.g. lints.
> +  # Defaults to "";
> +  checkPhase = ''
> +    ${pkgs.shellcheck}/bin/shellcheck $out/some/subpath/my-cool-script

Can we use `destination` here to avoid duplication?
