From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Tue, 19 Mar 2024 15:21:22 +0000
Message-ID: <294347.rc1530602173@nixpkgs.nixlore.dev>
In-Reply-To: <294347.rc1526925473@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev> <294347.rc1526925473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#discussion_r1530602173
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -444,7 +445,14 @@ let
> [...]
> +    lib.attrsets.optionalAttrs (attrs ? src.meta.homepage) {
> +      # should point to an http-browsable source tree, if available.
> +      # fetchers like fetchFromGitHub set it automatically.
> +      # this could be handled a lot easier if we nulled it instead
> +      # of having it be undefined, but that wouldn't match the
> +      # other attributes.
> +      repository = attrs.src.meta.homepage;
> +    } // {

> It is clear you gave no reason why this field should point to an HTTP-browsable site to begin with.

it is supposed to be presented to the user via sites like search.nixos.org

therefore it should be a link that can be opened by a browser

> This is irrelevant.

the existance of a similar but semantically different field is extremely relevant.

there is no reason for this field to represent a machine-readable git repository, as there is already another field that represents that.

> First, nothing hinders this field to be useful for other applications besides search.nixos.org.
> Second, nothing should hinder this field to be used by other applications besides search.nixos.org.

yes, that is correct.  any other application that wants a human-readable, HTTP-browseable source code repository can use this field, because that is what this field represents. 

> Third, what is the relevance? When I said this should be made for update scripts?

yes, that is exactly the relevance

> I merely suggested this could be a multi-valued field, since this is a typical occurrence in nature.

yes, while mirror repositories are common, i don't think modeling that is worth the added complexity.
1. most fetchers already handle mirrors in some way
2. having the user pick from a list of mirrors may cause confusion, needlessly clutter the UI, and make using the value more difficult

if you can show me a practical usecase where multiple values would be helpful, i can update this to allow multiple values.
