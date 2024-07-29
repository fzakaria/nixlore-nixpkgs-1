From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-manual: init
Date: Mon, 29 Jul 2024 18:10:49 +0000
Message-ID: <311459.c2256597719@nixpkgs.nixlore.dev>
In-Reply-To: <311459@nixpkgs.nixlore.dev>
References: <311459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311459#issuecomment-2256597719
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I root-caused this rebuild. Step to repro, in the nixpkgs root:

```
git checkout master
nix-build -A nixpkgs-manual
mv result result-on-master
git commit --allow-empty -m "testing"
nix-build -A nixpkgs-manual
nix-diff ./result-on-master ./result
```

Here's the diff:

```diff
- ./result-on-master:{out}
+ ./result:{out}
• The environments do not match:
    buildPhase=''
        /nix/store/k26j1ix7r2sj83f7rdrjjnsw3gb0zfyi-documentation-highlighter/loader.js

      cp -t out ./style.css ./anchor.min.js ./anchor-use.js

      nixos-render-docs manual html \
        --manpage-urls ./manpage-urls.json \
    -   --revision f4f322d1424aa547eba9cb092f905f5ceb9b639c \
    +   --revision 65abf7019bd37b6ad20ea008843ab4a9d316eaa5 \
        --stylesheet style.css \
        --stylesheet highlightjs/mono-blue.css \
        --script ./highlightjs/highlight.pack.js \
        --script ./highlightjs/loader.js \
''
```

The revision is being incorporated with these lines:

https://github.com/NixOS/nixpkgs/blob/4089e292e56c928b9cc6a2700567f9ecf89f3b80/doc/doc-support/package.nix#L61-L65

`lib.trivial.revisionWithDefault` has this implementation:

https://github.com/NixOS/nixpkgs/blob/4089e292e56c928b9cc6a2700567f9ecf89f3b80/lib/trivial.nix#L437-L445

Which makes the whole thing make sense. Every git revision makes this rebuild, because the documentation includes the git revision it was built with.

No other package includes the git revision it was built with in nixpkgs; the other usage is in `nixos/modules/misc/version.nix`, which uses it as a default for `options.system.revision`.
