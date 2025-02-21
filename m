From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tinygrad: 0.10.0 -> 0.10.2
Date: Fri, 21 Feb 2025 09:45:23 +0000
Message-ID: <379553.c2674070060@nixpkgs.nixlore.dev>
In-Reply-To: <379553@nixpkgs.nixlore.dev>
References: <379553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379553#issuecomment-2674070060
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This might need a patch to get `VIZ=1` to work? since it looks for assets relative to `tinygrad/viz/` which I'm not sure are installed to the output.

I was able to fix the `clang` backend issues.
I haven't tried `VIZ=1` yet.

EDIT:
Still haven't tried it, but the assets are copied to `$out`:
```
nixpkgs on  tinygrad
❯ , tree result/lib/python3.12/site-packages/tinygrad/viz/assets/
result/lib/python3.12/site-packages/tinygrad/viz/assets/
├── cdnjs.cloudflare.com
│   └── ajax
│       └── libs
│           └── highlight.js
│               └── 11.10.0
│                   ├── highlight.min.js
│                   ├── languages
│                   │   ├── cpp.min.js
│                   │   └── python.min.js
│                   └── styles
│                       └── default.min.css
├── d3js.org
│   └── d3.v5.min.js
├── dagrejs.github.io
│   └── project
│       └── dagre-d3
│           └── latest
│               └── dagre-d3.min.js
└── unpkg.com
    └── @highlightjs
        └── cdn-assets@11.10.0
            └── styles
                └── tokyo-night-dark.min.css

17 directories, 7 files
```
