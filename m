From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-statuses: 0.3.1 -> 0.4.0
Date: Tue, 08 Jul 2025 21:12:12 +0000
Message-ID: <423614.patch.6eb1407b716f@nixpkgs.nixlore.dev>
In-Reply-To: <423614@nixpkgs.nixlore.dev>
References: <423614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423614/commits/6eb1407b716fcfc775c0240c483ee5768115a81a
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bircni/git-statuses/blob/0.4.0/CHANGELOG.md
---
 pkgs/by-name/gi/git-statuses/package.nix | 26 +++---------------------
 1 file changed, 3 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/gi/git-statuses/package.nix b/pkgs/by-name/gi/git-statuses/package.nix
index e758657d7db1..07c0c8271411 100644
--- a/pkgs/by-name/gi/git-statuses/package.nix
+++ b/pkgs/by-name/gi/git-statuses/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   rustPlatform,
   pkg-config,
   openssl,
@@ -11,35 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-statuses";
-  version = "0.3.1";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "bircni";
     repo = "git-statuses";
     tag = finalAttrs.version;
-    hash = "sha256-pnqg32FH26NTtt7N5db/JGjjR3MbPOFPtMA2iZNFiSI=";
+    hash = "sha256-e4g4tiewhN5acrkGN9Y5+WO+ihogiJXmT4PlhLtyWcs=";
   };
 
-  patches = [
-    # This commit requires Rust 1.88, which is not yet in Nixpkgs.
-    (fetchpatch {
-      url = "https://github.com/bircni/git-statuses/commit/8bc32d1bd47d2a9e48f1408a9137213bae925912.patch";
-      hash = "sha256-JNWsv0DjwrSbMu/j2+XMoZKgvB1OgUA3b2BNuZTM/cA=";
-      revert = true;
-    })
-  ];
-
-  # fix tests, ref. https://github.com/bircni/git-statuses/pull/8
-  postPatch = ''
-    substituteInPlace src/tests/gitinfo_test.rs --replace-fail \
-      'let repo = git2::Repository::init(tmp_dir.path()).unwrap();' \
-      'let repo = git2::Repository::init(tmp_dir.path()).unwrap();
-       let mut config = repo.config().unwrap();
-       config.set_str("user.name", "Test User").unwrap();
-       config.set_str("user.email", "test@example.com").unwrap();'
-  '';
-
-  cargoHash = "sha256-thLyIxuAACtexqCddKWuUE8Vl0CeUEBP7XxDPYT23lg=";
+  cargoHash = "sha256-IqlVwh80yTzVHWi5L+EQzt5SksK7SlBowZy46HnA+FI=";
 
   # Needed to get openssl-sys to use pkg-config.
   env.OPENSSL_NO_VENDOR = 1;
