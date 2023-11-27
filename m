From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Mon, 27 Nov 2023 14:33:18 +0000
Message-ID: <269551.c1827952890@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1827952890
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rewrote it to use activation scripts (modeled after the one for `/usr/bin/env`) instead of `tmpfiles.d` rules, and also made the activation scripts shared between `stub-ld` and `nix-ld` through an intermediate option. So there's now also an option users can use to put any file they like in that location. The 32bit stub is also now still installed even when `nix-ld` is enabled, and the 32bit message doesn't suggest `nix-ld`, as it can't help for such executables.
