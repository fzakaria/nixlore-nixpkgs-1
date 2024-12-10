From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: workerd
Date: Tue, 10 Dec 2024 14:13:14 +0000
Message-ID: <355460.c2531751652@nixpkgs.nixlore.dev>
In-Reply-To: <355460@nixpkgs.nixlore.dev>
References: <355460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355460#issuecomment-2531751652
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is not much I can do about hashing as they don't provide guides on this stuff in nixpkgs manual.

Like how is this useful:
```
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'workerd'
         whose name attribute is located at /nix/store/lpbh575asd9ygl5dy4fw04hq93pkmcac-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'deps' of derivation 'workerd'
         at /nix/store/lpbh575asd9ygl5dy4fw04hq93pkmcac-source/pkgs/build-support/build-bazel-package/default.nix:113:3:
          112|
          113|   deps = stdenv.mkDerivation (fFetchAttrs // {
             |   ^
          114|     name = "${name}-deps.tar.gz";

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cannot coerce a set to a string: { hash = «thunk»; owner = "cloudflare"; repo = "workerd"; rev = «thunk»; }
```
