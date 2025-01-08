From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple_sdk's setup hook breaks /usr/bin/git in devshells
Date: Wed, 08 Jan 2025 23:10:34 +0000
Message-ID: <355486.c2578854023@nixpkgs.nixlore.dev>
In-Reply-To: <355486@nixpkgs.nixlore.dev>
References: <355486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355486#issuecomment-2578854023
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not able to reproduce with `DEVELOPER_DIR= nix run github:NixOS/nixpkgs#clang test.c -o test`. The only time I’ve seen that error is when two different role variables (such as `DEVELOPER_DIR` and `DEVELOPER_DIR_FOR_BUILD` resolve to the same suffix salt (e.g., `DEVELOPER_DIR_aarch64_apple_darwin`). That shouldn’t be happening normally.

Does this dev shell add the SDK to `packages`? It needs to be added to `buildInputs`. `packages` maps to `nativeBuildInputs`, which is technically the target packages input for `depsBuildBuild`. It normally doesn’t matter, but this is one of the situations where it does (since the SDK supports different versions in different roles for cross-compilation).
