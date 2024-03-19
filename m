From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Tue, 19 Mar 2024 10:20:05 +0000
Message-ID: <294347.rc1530087095@nixpkgs.nixlore.dev>
In-Reply-To: <294347.rc1526925473@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev> <294347.rc1526925473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#discussion_r1530087095
X-GitHub-Login: AndersonTorres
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

> it is clear that you are misunderstanding the point of this field.

It is clear you gave no reason why this field should point to an HTTP-browsable site to begin with.

> 
> it is not for use by update scripts, that is what `src.gitRepoUrl` is for.

This is irrelevant.
First, nothing hinders this field to be useful for other applications besides search.nixos.org. Second, nothing should hinder this field to be used by other applications besides search.nixos.org.

Third, what is the relevance? When I said this should be made for update scripts?
I merely suggested this could be a multi-valued field, since this is a typical occurrence in nature.

> 
> > As I said before, we should not rely on setting this automatically.
> 
> you say this, but you do not specify why.
> 
> please give an example of when setting this automatically would lead to undesired behavior. several (most?) of the `meta.*` fields are set automatically.

Behold!

![erro-crasso](https://github.com/NixOS/nixpkgs/assets/5954806/0454ee6c-f7af-47ef-8a93-b859708d1bdd)
