From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pkgs/stdenv/darwin:_move_bootstrap_files_defini?= =?utf-8?q?tions_to_bootstrap-fil=E2=80=A6?=
Date: Sun, 28 Jan 2024 22:43:27 +0000
Message-ID: <284628.c1913746210@nixpkgs.nixlore.dev>
In-Reply-To: <284628@nixpkgs.nixlore.dev>
References: <284628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284628#issuecomment-1913746210
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `linux` host tested the following, it's a no-op:

    $ nix build -f. hello --argstr system x86_64-darwin; nix build -f. hello --argstr system aarch64-darwin;

My mild worry is on `inherit (localSystem) system;`. I think it's removal should be a no-op on `darwin` as well. But mentioning it just in case.
