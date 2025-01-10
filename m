From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cargo-udeps: refactor meta, add changelog
Date: Fri, 10 Jan 2025 14:21:43 +0000
Message-ID: <372664.patch.2cb091fa7134@nixpkgs.nixlore.dev>
In-Reply-To: <372664@nixpkgs.nixlore.dev>
References: <372664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372664/commits/2cb091fa7134bbe457b48bf4e00be6483805ca55
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-udeps/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-udeps/default.nix b/pkgs/development/tools/rust/cargo-udeps/default.nix
index 15b725204d71..8763ead3a3da 100644
--- a/pkgs/development/tools/rust/cargo-udeps/default.nix
+++ b/pkgs/development/tools/rust/cargo-udeps/default.nix
@@ -27,11 +27,12 @@ rustPlatform.buildRustPackage rec {
   # Requires network access
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Find unused dependencies in Cargo.toml";
     homepage = "https://github.com/est31/cargo-udeps";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    changelog = "https://github.com/est31/cargo-udeps/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       b4dm4n
       matthiasbeyer
     ];
