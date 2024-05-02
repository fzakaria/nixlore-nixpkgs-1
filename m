From: "kotatsuyaki" <kotatsuyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clangd issues with clang and clang-tools package.
Date: Thu, 02 May 2024 10:14:34 +0000
Message-ID: <308482.c2090095873@nixpkgs.nixlore.dev>
In-Reply-To: <308482@nixpkgs.nixlore.dev>
References: <308482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308482#issuecomment-2090095873
X-GitHub-Login: kotatsuyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have met this issue before.  Swapping the order of `clang` and `clang-tools` in the list so that `clang-tools` come first solved it for me as a workaround.

The problem only happens in a `nix develop` devShell and not when, for example, using `nix shell` twice to add `clang` and `clang-tools` to `$PATH`, no matter the order.  The reason seems to be that only `nix develop` runs the setup hooks, and the setup hook of `clang` (wrapped) adds the path to unwrapped `clangd` to `$_PATH` that's added to `$PATH` by the stdenv setup file.  [Details in my messy note](https://blog.kotatsu.dev/posts/2024-04-10-nixpkgs-clangd-missing-headers/).
