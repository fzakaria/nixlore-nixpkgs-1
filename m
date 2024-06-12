From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.137.6 -> 0.138.6
Date: Wed, 12 Jun 2024 14:45:33 +0000
Message-ID: <319336.c2163218762@nixpkgs.nixlore.dev>
In-Reply-To: <319336@nixpkgs.nixlore.dev>
References: <319336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319336#issuecomment-2163218762
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, the upstream desktop file is referring to the binary from the `cli` package, which is currently not getting built. We'll need to build both the `cli` and `zed` packages, but buildRustPackage currently does not support that. I see two options for this: either update `buildRustPackage` with a list of targets to build (it already passes the `--package` flag to cargo) or split this derivation into two derivations that share the same source and are both dependencies of a metapackage, say `zed-editor -> {zed-editor-gui, zed-editor-cli}`.

Maybe someone else can work on this, I just wanted to try out zed.
