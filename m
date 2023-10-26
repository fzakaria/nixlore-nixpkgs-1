From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] document differences to built-in fetchers
Date: Thu, 26 Oct 2023 11:39:34 +0000
Message-ID: <263569.patch.b69488cf9785@nixpkgs.nixlore.dev>
In-Reply-To: <263569@nixpkgs.nixlore.dev>
References: <263569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263569/commits/b69488cf9785451bf0b9097468d50368c6682e28
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/fetchers.chapter.md | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
index ba7b1b190128..fb07e91b7216 100644
--- a/doc/builders/fetchers.chapter.md
+++ b/doc/builders/fetchers.chapter.md
@@ -1,12 +1,21 @@
 # Fetchers {#chap-pkgs-fetchers}
 
 Building software with Nix often requires downloading source code and other files from the internet.
-`nixpkgs` provides *fetchers* for different protocols and services. Fetchers are functions that simplify downloading files.
+To this end, Nixpkgs provides *fetchers*: functions to obtain remote sources via various protocols and services.
 
-## Caveats {#chap-pkgs-fetchers-caveats}
+As opposed to built-in fetchers such as [`builtins.fetchTarball`][https://nixos.org/manual/nix/stable/language/builtins.html#builtins-fetchTarball], which return a store path, Nixpkgs fetchers create [fixed output derivations](https://nixos.org/manual/nix/stable/#fixed-output-drvs).
+This means that files are downloaded at build time instead of at evaluation time, and are kept in the Nix store.
+The following table shows an overview of the differences:
+
+| Fetchers | Download | Output | Cache |
+|-|-|-|-|
+| `builtins.fetch*` | evaluation time | store path | `~/.cache/nix` |
+| `lib.fetch*` | build time | fixed output derivation | `/nix/store` |
 
-Fetchers create [fixed output derivations](https://nixos.org/manual/nix/stable/#fixed-output-drvs) from downloaded files.
-Nix can reuse the downloaded files via the hash of the resulting derivation.
+This significantly reduces the time needed to evaluate the entirety of Nixpkgs, and allows [Hydra](https://nixos.org/hydra) to retain sources used by Nixpkgs in the [public binary cache](https://cache.nixos.org).
+For these reasons, built-in fetchers are not allowed in Nixpkgs source code.
+
+## Caveats {#chap-pkgs-fetchers-caveats}
 
 The fact that the hash belongs to the Nix derivation output and not the file itself can lead to confusion.
 For example, consider the following fetcher:
