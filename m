From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Sat, 23 Mar 2024 00:40:56 +0000
Message-ID: <297654.rc1536467847@nixpkgs.nixlore.dev>
In-Reply-To: <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev> <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#discussion_r1536467847
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -23,66 +26,444 @@ The following table shows an overview of the differences:
>  
>  ## Caveats {#chap-pkgs-fetchers-caveats}
>  
> -The fact that the hash belongs to the Nix derivation output and not the file itself can lead to confusion.
> -For example, consider the following fetcher:
> +Because Nixpkgs fetchers are [fixed-output derivations](https://nixos.org/manual/nix/stable/glossary#gloss-fixed-output-derivation), they need you to specify a hash (this is what turns them into a fixed-output derivation).
> +This is usually done through a `hash` attribute.
> +However, **this hash is not a hash of the contents that are downloaded**, it is a hash that corresponds to the derivation output itself, and is calculated by Nix.

this isn't entirely true.  if `outputHashMode` is set to `"flat"`, it will be simply the hash of the output file, otherwise it will use the hash of the NAR archive.  see [outputHash](https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-outputHash)

in any case, phrasing it like this is kind of confusing, since it implies "the derivation output" is different from "the files that are downloaded".
