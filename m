From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: add passthru resolvedUrl
Date: Tue, 05 Aug 2025 05:37:03 +0000
Message-ID: <398843.c3153362348@nixpkgs.nixlore.dev>
In-Reply-To: <398843@nixpkgs.nixlore.dev>
References: <398843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398843#issuecomment-3153362348
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says aa9a2250c84d5cc0b9e6748b52c88c582420fdea `fetchurl: add passthru resolvedUrl` introduced unevaluatable `.src.resolvedUrl` attributes into a bunch of derivations. An example one:

```
$ nix eval --impure --expr 'with import ./. {}; AMB-plugins.src.resolvedUrl'
error:
       … while evaluating the attribute 'src.resolvedUrl'
         at /tmp/nb/nixpkgs/pkgs/build-support/fetchurl/default.nix:294:19:
          293|     passthru = {
          294|       inherit url resolvedUrl;
             |                   ^
          295|     }

       … while evaluating a branch condition
         at /tmp/nb/nixpkgs/pkgs/build-support/fetchurl/default.nix:206:5:
          205|     in
          206|     if mirrorName == null then url else "${lib.head mirrorList}${lib.elemAt mirrorSplit 1}";
             |     ^
          207| in

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a list but found null: null
```
