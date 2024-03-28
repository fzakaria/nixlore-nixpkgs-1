From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Thu, 28 Mar 2024 14:32:18 +0000
Message-ID: <294347.rc1543086185@nixpkgs.nixlore.dev>
In-Reply-To: <294347.rc1526919965@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev> <294347.rc1526919965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#discussion_r1543086185
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -45,6 +45,10 @@ Release branch. Used to specify that a package is not going to receive updates t
>  
>  The package’s homepage. Example: `https://www.gnu.org/software/hello/manual/`
>  
> +### `repository` {#var-meta-repository}
> +
> +HTTP-browsable source tree of the package. Automatically set if the package uses a `fetchFrom*` fetcher for its `src`. Example: `https://github.com/forthy42/gforth`

@AndersonTorres could you elaborate on this?

> Further, automatically filling this attribute is not a good idea. It should be explicitly set when desired.

I think this actually a great idea! When fetching from a repo, linking to that exact repo seems to be the sane thing to do, and exactly what I would expect as a user. Of course there are cases where that isn't possible (if you have multiple sources, when fetching from an unknown forge that we don't know how to translate, etc.), but those are the only ones that should be handled manually, IMO.

The other option of adding the new meta field to every single package manually results in additional (and unnecessary) maintainer load.
