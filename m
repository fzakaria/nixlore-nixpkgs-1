From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add "Organizing packages with callPackage" chapter
Date: Sun, 03 Dec 2023 00:02:56 +0000
Message-ID: <270696.rc1412897983@nixpkgs.nixlore.dev>
In-Reply-To: <270696.patch.9edc010c01b9@nixpkgs.nixlore.dev>
References: <270696@nixpkgs.nixlore.dev> <270696.patch.9edc010c01b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270696#discussion_r1412897983
X-GitHub-Login: infinisil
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

Not entirely true. `callPackage` also adds `.override` which can be used to override these arguments.
