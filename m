From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bitwarden-cli: remove dangling symlinks in output
Date: Wed, 12 Feb 2025 21:55:47 +0000
Message-ID: <381559.patch.3f7955e78648@nixpkgs.nixlore.dev>
In-Reply-To: <381559@nixpkgs.nixlore.dev>
References: <381559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381559/commits/3f7955e7864810f5e5d061887ecd30dd9ddea560
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwarden-cli/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
index e5e81886f0d6..93f2d9bcf7e0 100644
--- a/pkgs/by-name/bi/bitwarden-cli/package.nix
+++ b/pkgs/by-name/bi/bitwarden-cli/package.nix
@@ -69,6 +69,13 @@ buildNpmPackage rec {
     shopt -u globstar
   '';
 
+  postInstall = ''
+    # Remove the @bitwarden modules as they are broken (but unused) symlinks
+    rm -rf $out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden
+    # Remove .bin directory as it contains broken symlinks
+    rm -rf $out/lib/node_modules/@bitwarden/clients/node_modules/.bin
+  '';
+
   passthru = {
     tests = {
       vaultwarden = nixosTests.vaultwarden.sqlite;
