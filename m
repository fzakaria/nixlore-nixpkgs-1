From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update content on dockerTools.buildImage and follow doc conventions
Date: Thu, 11 Jan 2024 17:05:00 +0000
Message-ID: <278956.rc1449154790@nixpkgs.nixlore.dev>
In-Reply-To: <278956.rc1449139096@nixpkgs.nixlore.dev>
References: <278956@nixpkgs.nixlore.dev> <278956.rc1449139096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278956#discussion_r1449154790
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -36,84 +48,216 @@ buildImage {
> [...]
>  
> -```ShellSession
> -$ docker images
> -REPOSITORY   TAG      IMAGE ID       CREATED              SIZE
> -hello        latest   de2bf4786de6   About a minute ago   25.2MB
> -```
> +  If a derivation is used in this attribute, its output path will be used instead.
> +  Because of this, it's a common usage to see `pkgs.buildEnv` used in this attribute.

thoughts: Path coercion is a very broadly applied behavior in the Nix language. I think we do want to refer to path-coercible values as just paths, but that won't relieve us of the duty to be very clear, so I think we should always link to a page (e.g. in the Nix manual or nix.dev) that clarifies and disambiguates terms, as well as serve as a writing guide. It should include at least this info:

- path value: the native type returned by path literals among others
- path: anything that coerces to a valid path after `${}` coercion, realisation and placeholder substitution
- relative path string: not a Nix concept, but just a normal string containing a relative path

I'm pretty sure we don't have a suitable page yet, but we need one. I don't think the Nix glossary is suitable because it's about the group of terms. The glossary should definitely refer to the page though.
