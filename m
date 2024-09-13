From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymupdf: fix "mupdf not found" import error
Date: Fri, 13 Sep 2024 08:42:14 +0000
Message-ID: <334596.c2348379994@nixpkgs.nixlore.dev>
In-Reply-To: <334596@nixpkgs.nixlore.dev>
References: <334596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334596#issuecomment-2348379994
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do I test this? I [tried](https://wiki.nixos.org/wiki/Nixpkgs/Reviewing_changes) to set

```
nixpkgs.overlays =
  let
    owner = "bennofs";
    branchname = "fix-pymupdf";
    pkgsReview = pkgs.fetchzip {
      url = "https://github.com/${owner}/nixpkgs/archive/${branchname}.tar.gz";
      sha256 = "sha256-i6rDWzvPHFl143VzJmBzhRzlz10SKewe4uuRarPUygY=";
    };
  in
  [
    (self: super: {
      review = import pkgsReview {
        overlays = [ ];
        inherit (super) config;
      };
      python312Packages.pymupdf = self.review.python312Packages.pymupdf;
    })
  ];
```

but that results in errors "attribute 'pip' missing" and "attribute 'python' missing".
