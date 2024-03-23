From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Sat, 23 Mar 2024 02:54:58 +0000
Message-ID: <297654.rc1536546588@nixpkgs.nixlore.dev>
In-Reply-To: <297654.rc1536477030@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev> <297654.rc1536477030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#discussion_r1536546588
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -23,66 +26,444 @@ The following table shows an overview of the differences:
> [...]
> +
> +Downloads content from a given URL and stores the unaltered contents within the Nix store.
> +
> +`fetchurl` uses {manpage}`curl(1)` internally, and allows its behaviour to be modified by specifying a few attributes in the argument to `fetchurl` (see the documentation for attributes `curlOpts`, `curlOptsList`, and `netrcPhase`).
> +
> +### File naming {#sec-pkgs-fetchers-fetchurl-file-naming}
> +
> +The name of the file within the Nix store is controlled by the hash given to `fetchurl`, and also the `name` (or `pname` and `version`) values.

The Nix manual uses "derivation name" for the symbolic part of the name (which in the case of `fetchurl` would be determined by the `name` or `pname` + `version` attributes). I wanted to refer to the file name in this case, but the naming gets very confusing very fast (see below), so I prefer to stick to "name of the file within the Nix store" for now. At some point I want to attach a glossary to the Nixpkgs manual to make it easier to refer to names and their definitions, and at that point I hope I can start clarifying definitions in other manuals as well.

Why it gets very confusing very fast:
- In theory what I want to refer should be called the store path, but the [Nix manual glossary](https://nixos.org/manual/nix/stable/glossary#gloss-store-path) has a definition for store path which is not coherent with the [store path section](https://nixos.org/manual/nix/stable/store/store-path) in the same manual.
- Calling it a "file within the Nix store" is also not entirely true because there can be Nix stores that aren't part of the filesystem, but I couldn't find any better term that is easily understandable for the main audience of the manual.

Given that most people reading the manual will think of the Nix store as the one in their local filesystem, I chose to use that as an assumption. The people who are aware of other store types and its quirks should be able to understand that the "file" part doesn't matter and this section is talking about the name of the object in the store more generally.
