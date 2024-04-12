From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] vscode-utils: Set the sourceRoot attribute on vscode extensions
Date: Fri, 12 Apr 2024 15:09:26 +0000
Message-ID: <303445.c2051950097@nixpkgs.nixlore.dev>
In-Reply-To: <303445@nixpkgs.nixlore.dev>
References: <303445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303445#issuecomment-2051950097
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DontEatOreo It needs a review. Consider running `nixpkgs-review` here and posting the results.

From my brief attempt. `nixpkgs-review` did not finish. Package `vscode-extension-ms-python-python-2023.1.10091012` requires `python3.11-debugpy-1.8.0` which takes forever to build. While at master it builds quickly. ~~I don't know why it takes that much long to build this.~~  It doesn't use all cores. It just takes forever long to build.

To replicate, at `release-23.11`, try to run: `nix build .#python311Packages.debugpy`

`debugpy` has a version mismatch 1.8.0 (stable) -> 1.8.1 (unstable)

Master has a fix for it:

> disabledTests = [ "test_attach_pid_client" ];

This fix works (I tested it). So `debugpy` needs a backport too. Then `nixpkgs-review` will hopefully complete.

Workaround:

> nixpkgs-review pr --post-result --skip-package vscode-extensions.ms-python.python 303445
