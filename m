From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.hypothesis: remove enum34
Date: Fri, 21 Mar 2025 14:10:05 +0000
Message-ID: <389263.c2743487086@nixpkgs.nixlore.dev>
In-Reply-To: <389263@nixpkgs.nixlore.dev>
References: <389263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389263#issuecomment-2743487086
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't for me, due to dependency on trove-classifiers
```
$ NIXPKGS_ALLOW_INSECURE=1 nix-shell -I nixpkgs=. -p python2Packages.hypothesis
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'shell'
         whose name attribute is located at /home/arne/nixpkgs-wt-2/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'buildInputs' of derivation 'shell'
         at /home/arne/nixpkgs-wt-2/pkgs/stdenv/generic/make-derivation.nix:422:7:
          421|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          422|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          423|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: trove-classifiers-2025.1.15.22 not supported for interpreter python2.7
```
For that matter this PR does not affect eval, only functionality
