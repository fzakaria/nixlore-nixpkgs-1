From: "Leon" <99900077+leon-erd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs/rust: small fix for nightly in derivation snippet
Date: Sat, 02 Mar 2024 00:07:08 +0000
Message-ID: <292688.patch.2a89a1acf8ab@nixpkgs.nixlore.dev>
In-Reply-To: <292688@nixpkgs.nixlore.dev>
References: <292688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292688/commits/2a89a1acf8ab95a6dd3ab9a9e0b45bde9f55bdd1
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.section.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 76ac7b6cb2d2..4ba556c69d5a 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -903,8 +903,8 @@ with import <nixpkgs>
 };
 let
   rustPlatform = makeRustPlatform {
-    cargo = rust-bin.stable.latest.minimal;
-    rustc = rust-bin.stable.latest.minimal;
+    cargo = rust-bin.selectLatestNightlyWith (toolchain: toolchain.default);
+    rustc = rust-bin.selectLatestNightlyWith (toolchain: toolchain.default);
   };
 in
 
