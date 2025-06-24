From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cargo: Add cargo-wrapper for adding cargo subcommands to Cargo's environment
Date: Tue, 24 Jun 2025 20:05:09 +0000
Message-ID: <419668.r2955152998@nixpkgs.nixlore.dev>
In-Reply-To: <419668@nixpkgs.nixlore.dev>
References: <419668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419668#pullrequestreview-2955152998
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The diffs are unnecessarily large due to indentation, please do something like this instead (for zed-editor, at least) to make the review easier:

```nix
let
  buildRustPackage = rustPlatform.buildRustPackage.override
  (old: {
    cargo = old.cargo.withCommands (
      c: [ c.cargo-about ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ c.cargo-bundle ]
    );
  });
in
buildRustPackage (finalAttrs: {
```
