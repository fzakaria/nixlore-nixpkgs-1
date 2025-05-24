From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2025-05-18: Python 3.13
Date: Sat, 24 May 2025 05:30:54 +0000
Message-ID: <408185.c2906453945@nixpkgs.nixlore.dev>
In-Reply-To: <408185@nixpkgs.nixlore.dev>
References: <408185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408185#issuecomment-2906453945
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 033d93e793a5dfa4abd900e36cfabc038827af0f `python3: 3.12.10 -> 3.13.3` broke the eval of `noto-fonts-color-emoji` in `staging` as:
```
$ nix-instantiate -A noto-fonts-color-emoji
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'noto-fonts-color-emoji-2.047'
         whose name attribute is located at pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'nativeBuildInputs' of derivation 'noto-fonts-color-emoji-2.047'
         at pkgs/stdenv/generic/make-derivation.nix:532:13:
          531|             depsBuildBuild = elemAt (elemAt dependencies 0) 0;
          532|             nativeBuildInputs = elemAt (elemAt dependencies 0) 1;
             |             ^
          533|             depsBuildTarget = elemAt (elemAt dependencies 0) 2;

       … while calculating requiredPythonModules for python3.13-nototools-0.2.20:

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: typed-ast-1.5.5 not supported for interpreter python3.13
```
