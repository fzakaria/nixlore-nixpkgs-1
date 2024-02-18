From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: Enable tests, multi-outputs
Date: Sun, 18 Feb 2024 17:17:50 +0000
Message-ID: <282524.c1951390303@nixpkgs.nixlore.dev>
In-Reply-To: <282524@nixpkgs.nixlore.dev>
References: <282524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282524#issuecomment-1951390303
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change broke `libgit2_1_3_0` build and a few of it's reverse dependencies. Hydra sees the failure as https://hydra.nixos.org/job/nixpkgs/trunk/libgit2_1_3_0.x86_64-linux

```
Running phase: checkPhase
++ ./libgit2_tests -v -xonline -xclone::nonetwork::bad_urls -xrepo::init::extended_1 -xrepo::template::extended_with_template_and_shared_mode
/nix/store/yq9qag5ak3w15nhcqplnhxpny6295l36-stdenv-linux/setup: line 1593: ./libgit2_tests: No such file or directory
```
