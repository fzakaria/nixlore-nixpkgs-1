From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <1771332+vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] just: genereate man pages and shell completions dynamically
Date: Fri, 07 Jun 2024 13:36:53 +0000
Message-ID: <318014.patch.4e0f7076f1d4@nixpkgs.nixlore.dev>
In-Reply-To: <318014@nixpkgs.nixlore.dev>
References: <318014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318014/commits/4e0f7076f1d48c0458c4ecc1b41c104fe33ce73f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These assets are no longer present in the repository

(cherry picked from commit 669bc7294960d973f43dfee3e200ca06186aee29)
---
 pkgs/by-name/ju/just/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ju/just/package.nix b/pkgs/by-name/ju/just/package.nix
index 1a24bd46d8fc..c598c2d1ed5a 100644
--- a/pkgs/by-name/ju/just/package.nix
+++ b/pkgs/by-name/ju/just/package.nix
@@ -56,6 +56,14 @@ rustPlatform.buildRustPackage rec {
   postBuild = ''
     cargo run --package generate-book
 
+    mkdir -p completions man
+
+    cargo run -- --man > man/just.1
+
+    for shell in bash fish zsh; do
+        cargo run -- --completions $shell > completions/just.$shell
+    done
+
     # No linkcheck in sandbox
     echo 'optional = true' >> book/en/book.toml
     mdbook build book/en
