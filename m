From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib-bin: cudatoolkit -> redist packages
Date: Wed, 14 Feb 2024 18:52:28 +0000
Message-ID: <288829.rc1489924740@nixpkgs.nixlore.dev>
In-Reply-To: <288829.rc1489878965@nixpkgs.nixlore.dev>
References: <288829@nixpkgs.nixlore.dev> <288829.rc1489878965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288829#discussion_r1489924740
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/test_cuda.py b/pkgs/development/python-modules/jaxlib/test_cuda.py

GPU access isn't possible inside the Nix sandbox unless you relax it, but you can package a script which, when run _outside_ the sandbox our inside a relaxed one, would test jaxlib for the GPU support: `nix run .#python3Packages.jaxlibWithCuda.passthru.test_cuda`.

Later we can also reuse this script to expose a `passthru.tests`-like check with the `requiredSystemFeatures = [ "cuda" ]`
