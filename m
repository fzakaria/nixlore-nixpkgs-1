From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler-{app,env}: expose pname and version in derivation
Date: Tue, 26 Nov 2024 12:01:57 +0000
Message-ID: <356307.c2500536965@nixpkgs.nixlore.dev>
In-Reply-To: <356307@nixpkgs.nixlore.dev>
References: <356307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356307#issuecomment-2500536965
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says b497dfa184430d92f79ca1e41e80a1134f10020d `bundler-{app,env}: expose pname and version in derivation` broke the eval of `bintoolsDualAs` in `staging` as:
```
$ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-instantiate -A bintoolsDualAs
error:
       … while evaluating the 'name' attribute of a derivation

       … while evaluating a branch condition
         at lib/strings.nix:2627:3:
         2626|   # First detect the common case of already valid strings, to speed those up
         2627|   if stringLength string <= 207 && okRegex string != null
             |   ^
         2628|   then unsafeDiscardStringContext string

       … in the left operand of the AND (&&) operator
         at lib/strings.nix:2627:33:
         2626|   # First detect the common case of already valid strings, to speed those up
         2627|   if stringLength string <= 207 && okRegex string != null
             |                                 ^
         2628|   then unsafeDiscardStringContext string

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The `version` attribute cannot be null.
```
