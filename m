From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Thu, 21 Nov 2024 16:15:26 +0000
Message-ID: <354823.c2491674698@nixpkgs.nixlore.dev>
In-Reply-To: <354823@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#issuecomment-2491674698
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These failed builds are due to test cases of `arxiv.py` which establishes
http connections to arxiv api, which in sandbox fails. 

I built the package with 

```sh
$ nix build --option sandbox false .#python3Packages.arxiv
```

Should I disable these tests on `arxiv.py` derivation or somehow disable
sandbox on build?
