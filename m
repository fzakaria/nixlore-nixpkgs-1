From: "Technius" <Technius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tree-sitter v0.25.3 (with `webUISupport` enabled)
Date: Sat, 24 May 2025 01:26:23 +0000
Message-ID: <409511.c2906258234@nixpkgs.nixlore.dev>
In-Reply-To: <409511@nixpkgs.nixlore.dev>
References: <409511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409511#issuecomment-2906258234
X-GitHub-Login: Technius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed in emscripten. This overlay should work as a workaround until the next release of emscripten.
```
tree-sitter = prev.tree-sitter.override {
  webUISupport = true;
};

emscripten = prev.emscripten.overrideAttrs (attrs: {
  patches = (attrs.patches or [ ]) ++ [
    # These patches are needed to fix issues with overriding EM_CACHE
    (final.fetchpatch { url = "https://github.com/emscripten-core/emscripten/commit/99c6e41154f701e423074e33a4fdaf5eea49d073.patch"; hash = "sha256-/wkhz08NhbgxsrXd7YFfdCGX6LrS2Ncct8dcwxBMsjY="; })
    (final.fetchpatch { url = "https://github.com/emscripten-core/emscripten/commit/f4d358d740a238b67a1d6935e71638519d25afa0.patch"; hash = "sha256-hib5ZAN/R2dH+rTv3nYF37+xKZmeboKxnS+5mkht2lM="; })
  ];
});
```
