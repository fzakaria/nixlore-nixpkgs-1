From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tree-sitter-0.25.1 (webUISupport)
Date: Fri, 14 Mar 2025 01:01:32 +0000
Message-ID: <389691.c2723054942@nixpkgs.nixlore.dev>
In-Reply-To: <389691@nixpkgs.nixlore.dev>
References: <389691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389691#issuecomment-2723054942
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is a result of https://github.com/tree-sitter/tree-sitter/pull/3758, we'll want to replace https://github.com/NixOS/nixpkgs/blob/862134e47687b973489280d890e9c6af3888ab40/pkgs/development/tools/parsing/tree-sitter/default.nix#L196

with `cargo run --package xtask -- build-wasm` (using the command they appear to use in their build pipeline) or similar?
