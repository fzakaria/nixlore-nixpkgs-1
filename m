From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 8.6.0 -> 8.7.1
Date: Fri, 29 Mar 2024 21:17:39 +0000
Message-ID: <299580.c2027745547@nixpkgs.nixlore.dev>
In-Reply-To: <299580@nixpkgs.nixlore.dev>
References: <299580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299580#issuecomment-2027745547
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-darwin passthru tests fail to eval. This is rebased onto master.

```
❯ x86_64-darwin-build -A curl.tests
error:
       … while calling the 'derivationStrict' builtin
         at /builtin/derivation.nix:1:205:
       … while evaluating derivation 'curl-static-x86_64-apple-darwin-8.7.1'
         whose name attribute is located at /home/hexa/git/nixos/staging/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'CXX' of derivation 'curl-static-x86_64-apple-darwin-8.7.1'
         at /home/hexa/git/nixos/staging/pkgs/tools/networking/curl/default.nix:151:3:
          150|
          151|   CXX = "${stdenv.cc.targetPrefix}c++";
             |   ^
          152|   CXXCPP = "${stdenv.cc.targetPrefix}c++ -E";

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: don't yet have a `targetPackages.darwin.LibsystemCross for x86_64-apple-darwin`
```

```
nix-repl> curl.tests
{
  coeurl = «derivation /nix/store/bqppr9zyls0ngmcjwcr2k32ygrpwvmab-coeurl-0.3.0.drv»;
  curlpp = «derivation /nix/store/fkqy9pbwwz73byyn72cbpvlv950k289f-curlpp-0.8.1.drv»;
  haskell-curl = «derivation /nix/store/c3sjbf6nvnnl7n569q425zdi2az27rc4-curl-1.3.8.drv»;
  nginx-http3 = ^[[A{ ... };
  ocaml-curly = «derivation /nix/store/v8zvag71n6b3jpxxwacdl6zzfi6b228k-ocaml5.1.1-curly-0.3.0.drv»;
  php-curl = «derivation /nix/store/vrdzs5rwvjw4480l3sfgwnc6rlhf40d3-php-curl-8.2.17.drv»;
  pkg-config = «derivation /nix/store/2vdn264km8dwad8x8pc9gg7aqlkmnkqj-check-meta-pkg-config-modules-for-curl-8.7.1.drv»;
  pycurl = «derivation /nix/store/f3v66mlrj0qjz2aq5p2s89dllpzb3d53-python3.11-pycurl-7.45.3.drv»;
  static = «error: don't yet have a `targetPackages.darwin.LibsystemCross for x86_64-apple-darwin`»;
  withCheck = «derivation /nix/store/ky3l3a7iilqkdb3y8ghvqbda2wyg6j1q-curl-8.7.1.drv»;
}
```

Added in 817d20170dc6b7b2c195a6c3271d88789f206b0b by @alyssais. PTAL.
