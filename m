From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.whey: follow contributing guidelines
Date: Sat, 08 Feb 2025 22:22:32 +0000
Message-ID: <375956.c2645965200@nixpkgs.nixlore.dev>
In-Reply-To: <375956@nixpkgs.nixlore.dev>
References: <375956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375956#issuecomment-2645965200
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BIsect says 53553b3cd71bbcbe224b6451cf03fd98e993ced2 `python313Packages.whey: follow contributing guidelines` added unevaluatable attribute `python3Packages.whey.optional-dependencies.all` in `master`:

```
$ nix eval --impure --expr 'with import ./. {}; python3Packages.whey.optional-dependencies.all'
error:
       … while evaluating the attribute 'whey.optional-dependencies.all'
         at pkgs/development/python-modules/whey/default.nix:58:5:
           57|   optional-dependencies = {
           58|     all = lib.flatten (lib.attrValues (lib.filterAttrs (n: v: n != "all") optional-dependencies));
             |     ^
           59|     editable = [

       … while calling the 'concatMap' builtin
         at lib/lists.nix:434:10:
          433|     if isList x
          434|     then concatMap (y: flatten y) x
             |          ^
          435|     else [x];

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'optional-dependencies' missing
       at pkgs/development/python-modules/whey/default.nix:65:10:
           64|       pyproject-parser
           65|     ] ++ pyproject-parser.optional-dependencies.readme;
             |          ^
           66|   };
```
