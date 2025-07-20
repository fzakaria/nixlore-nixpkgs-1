From: "xsyxnx" <xsyxnx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geph5: GUI login fails with "missing field 'obfs_key'" error
Date: Sun, 20 Jul 2025 04:23:45 +0000
Message-ID: <419271.c3093191139@nixpkgs.nixlore.dev>
In-Reply-To: <419271@nixpkgs.nixlore.dev>
References: <419271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419271#issuecomment-3093191139
X-GitHub-Login: xsyxnx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Title: geph5-0.2.61 fails to build: Rust edition mismatch in sosistab3_route! / legacy_route! macros

### Error description
`geph5-0.2.61` from nixpkgs fails to compile with four identical errors inside the `sosistab3_route!` and `legacy_route!` procedural macros.  
The compiler reports that it cannot `.await` a `Future` because the crate is still on Rust 2015 edition.

### Steps to reproduce (maybe)
1. Add `geph5` to `environment.systemPackages` in `configuration.nix`
2. `sudo nixos-rebuild switch --flake /etc/nixos#nixos`

### Build failed log
**I've attached the full build log; please refer to the attachment for complete details.**
[error_log.txt](https://github.com/user-attachments/files/21332931/error_log.txt)

### Additional context
- I previously built the same upstream revision (`903f17fc4adbeebcfb0a206c3b6af7befc5b04a0`) successfully via an overlay that used `rustPlatform.buildRustPackage` with `buildAndTestSubdir = "binaries/geph5-client"`  
- The nixpkgs derivation appears to build the entire workspace instead of only `geph5-client`, which pulls in `geph5-broker` and triggers the edition error  
- Upstream `Cargo.toml` at that revision still declares `edition = "2021"` for `geph5-broker`, but the macros assume 2018+ await syntax; likely needs a back-ported patch or a newer upstream tag
- Also, the version shown on https://search.nixos.org/packages is still `0.2.61`, which seems outdated compared to upstream.
