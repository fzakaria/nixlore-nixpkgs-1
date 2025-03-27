From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.fileset.toSource complains about symlinks outside its root
Date: Thu, 27 Mar 2025 22:23:51 +0000
Message-ID: <393845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393845
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproducer at https://github.com/SFrijters/broken-fileset

If I run one of 
* `nix build github:SFrijters/broken-fileset#pkg-direct-src`
* `nix build github:SFrijters/broken-fileset#pkg-link-src`
* `nix build github:SFrijters/broken-fileset#pkg-direct-fileset`
I get an expected Python error because I just put in a stripped down dummy package for this example.

However, if I run
* `nix build github:SFrijters/broken-fileset#pkg-link-fileset`
I get `error: path '/nix/store/1izq6nid5aq38fgnwar687cs4i9ldm66-source/link' is a symlink`.

The `src` variants use a direct `src = ./.` attribute and the `fileset` variants use a `fileset.toSource` call.
The link package points to a symlink that points to the common directory, so the indirection is outside the actual package being called.

Expected behaviour: `lib.fileset.toSource` should not care about symlinks.

@infinisil, thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393845
