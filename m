From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mixRelease fails when cross compiling under QEMU
Date: Sun, 16 Mar 2025 21:05:46 +0000
Message-ID: <390192.c2727646681@nixpkgs.nixlore.dev>
In-Reply-To: <390192@nixpkgs.nixlore.dev>
References: <390192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390192#issuecomment-2727646681
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Checking for cross-comp in nix should be done with `!(lib.systems.equals (lib.systems.elaborate stdenv.buildPlatform) (lib.systems.elaborate stdenv.hostPlatform))`.

Are you sure it's that complicated? It's super common across nixpkgs to check for cross compilation with just `stdenv.hostPlatform != stdenv.buildPlatform`.

(And for the record, @mayl, cross compilation *can be* detected at eval time. Emulation is something completely different, so this issue should probably be renamed to avoid using the wrong terminology)
