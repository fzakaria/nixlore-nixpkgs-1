From: "rummik" <rummik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aseprite: 1.3.7 -> 1.3.13
Date: Wed, 21 May 2025 20:36:54 +0000
Message-ID: <377614.rc2101123658@nixpkgs.nixlore.dev>
In-Reply-To: <377614.patch.415318fedf90@nixpkgs.nixlore.dev>
References: <377614@nixpkgs.nixlore.dev> <377614.patch.415318fedf90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377614#discussion_r2101123658
X-GitHub-Login: rummik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
> @@ -33,15 +33,37 @@
> [...]
> +  sourceRoot = "aseprite-source";
> +
> +  postUnpack = ''
> +    # Link additional translations. Note: Although there's an English
> +    # translation in the strings repo, it might not be up-to-date with the
> +    # existing file, so it's important to not clobber the existing file when
> +    # bringing in the translations.
> +    cp --symbolic-link --no-clobber $PWD/aseprite-strings/* ./aseprite-source/data/strings

Removing `--symbolic-link` here should fix translations.  May also want to update the comment since it's being copied rather than linked
