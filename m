From: "Valentin Gagarin" <valentin@fricklerhandwerk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fetchers are under `pkgs`
Date: Thu, 26 Oct 2023 11:39:35 +0000
Message-ID: <263569.patch.0b63f7ade964@nixpkgs.nixlore.dev>
In-Reply-To: <263569@nixpkgs.nixlore.dev>
References: <263569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263569/commits/0b63f7ade964735824273f0ab7167f2a1c355797
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/fetchers.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
index fb07e91b7216..37ec0a3e20b0 100644
--- a/doc/builders/fetchers.chapter.md
+++ b/doc/builders/fetchers.chapter.md
@@ -10,7 +10,7 @@ The following table shows an overview of the differences:
 | Fetchers | Download | Output | Cache |
 |-|-|-|-|
 | `builtins.fetch*` | evaluation time | store path | `~/.cache/nix` |
-| `lib.fetch*` | build time | fixed output derivation | `/nix/store` |
+| `pkgs.fetch*` | build time | fixed output derivation | `/nix/store` |
 
 This significantly reduces the time needed to evaluate the entirety of Nixpkgs, and allows [Hydra](https://nixos.org/hydra) to retain sources used by Nixpkgs in the [public binary cache](https://cache.nixos.org).
 For these reasons, built-in fetchers are not allowed in Nixpkgs source code.
