From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet: Fix build failures on Darwin
Date: Fri, 09 Feb 2024 00:25:26 +0000
Message-ID: <286572.c1935139545@nixpkgs.nixlore.dev>
In-Reply-To: <286572@nixpkgs.nixlore.dev>
References: <286572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286572#issuecomment-1935139545
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In nixpkgs these errors have been typically worked around with:

```
env = lib.optionalAttrs stdenv.cc.isClang {
    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-function-pointer-types";
};
```

Though I'm not sure how to apply this to `jekyll`'s `nokogiri` specifically, since that derivation is generated from a gemset.
