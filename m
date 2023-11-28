From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add "Organizing packages with callPackage" chapter
Date: Tue, 28 Nov 2023 22:14:35 +0000
Message-ID: <270696.rc1408484166@nixpkgs.nixlore.dev>
In-Reply-To: <270696.patch.9edc010c01b9@nixpkgs.nixlore.dev>
References: <270696@nixpkgs.nixlore.dev> <270696.patch.9edc010c01b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270696#discussion_r1408484166
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/organizing.chapter.md b/doc/using/organizing.chapter.md
> @@ -0,0 +1,96 @@
> [...]
> +    url = "http://example.org/libfoo-1.2.3.tar.bz2";
> +    hash = "sha256-tWxU/LANbQE32my+9AXyt3nCT7NBVfJ45CX757EMT3Q=";
> +  };
> +  nativeBuildInputs = [zlib];
> +}
> +```
> +
> +Then `pkgs.callPackage ./foo.nix { }` is equivalent to `import ./foo.nix { inherit (pkgs) stdenv fetchurl zlib; }`. The second argument to `callPackage` can be used to override arguments or to specify extra arguments that aren't in Nixpkgs.

Unfortunately the GitHub UI is broken and I can't select regions that contain a code block... Imagine the above sample adapted accordingly.

I think this is a nice and powerful way of explaining what `callPackage` does. But it is, as far as I can tell, completely agnostic to packages.

```suggestion
Then `attrs.callPackage ./foo.nix { }` is equivalent to `import ./foo.nix { inherit (attrs) foo bar baz; }`.
The second argument to `callPackage` can be used to override arguments or to specify extra arguments that aren't in `attrs`.
```

I suggest consistently documenting it as such. When I read this and reflect on how all of this Nix stuff was for me back when I started out, I vividly remember how every piece of information being super specific to all these Nixpkgs idioms made it extremely confusing. It took on the order of a year or more (and I talked to many who experienced the same) to realise what is just a tool and what is domain-specific.

@nobbz wrote an introductory [article on `callPackage`](https://summer.nixos.org/blog/callpackage-a-tool-for-the-lazy/) last year (my name is in there, but I only reviewed the hell out of it), which is still *somewhat* Nixpkgs specific and therefore should eventually end up as an official tutorial. But in reference documentation, IMHO, we should describe what it is and how it works, and that's all. And maybe somewhere in some overview say that `callPackage` is used for this or that (which the line following this comment does).
