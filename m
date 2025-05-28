From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: fix eval
Date: Wed, 28 May 2025 09:35:23 +0000
Message-ID: <411634.c2915644330@nixpkgs.nixlore.dev>
In-Reply-To: <411634@nixpkgs.nixlore.dev>
References: <411634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411634#issuecomment-2915644330
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval for discourse still fails https://github.com/piotrkwiecinski/nixpkgs-review-gha/actions/runs/15294870323/job/43021474926

```

       … while evaluating the attribute 'tests'
         at /home/runner/.cache/nixpkgs-review/pr-411634/nixpkgs/pkgs/servers/web-apps/discourse/default.nix:436:7:
          435|       ruby = rubyEnv.wrappedRuby;
          436|       tests = import ../../../../nixos/tests/discourse.nix {
             |       ^
          437|         inherit (stdenv) system;

       … from call site
         at /home/runner/.cache/nixpkgs-review/pr-411634/nixpkgs/pkgs/servers/web-apps/discourse/default.nix:436:15:
          435|       ruby = rubyEnv.wrappedRuby;
          436|       tests = import ../../../../nixos/tests/discourse.nix {
             |               ^
          437|         inherit (stdenv) system;

       error: function 'anonymous lambda' called without required argument 'lib'
       at /home/runner/.cache/nixpkgs-review/pr-411634/nixpkgs/nixos/tests/discourse.nix:6:1:
            5|
            6| {
             | ^
            7|   package,
```
