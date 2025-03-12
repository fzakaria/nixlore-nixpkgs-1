From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brush: add missing passthru.shellPath
Date: Wed, 12 Mar 2025 03:31:45 +0000
Message-ID: <389146.patch.21a6cc3ed198@nixpkgs.nixlore.dev>
In-Reply-To: <389146@nixpkgs.nixlore.dev>
References: <389146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389146/commits/21a6cc3ed198b011528b7968f9897e8241fbaff5
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brush/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/br/brush/package.nix b/pkgs/by-name/br/brush/package.nix
index 34dc141a49bd..80c5c2dac5dc 100644
--- a/pkgs/by-name/br/brush/package.nix
+++ b/pkgs/by-name/br/brush/package.nix
@@ -35,6 +35,8 @@ rustPlatform.buildRustPackage rec {
   doCheck = false;
 
   passthru = {
+    shellPath = "/bin/brush";
+
     tests = {
       complete = testers.testEqualContents {
         assertion = "brushinfo performs to inspect completions";
