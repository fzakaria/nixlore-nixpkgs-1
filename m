From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add updateScript
Date: Mon, 12 Feb 2024 16:17:49 +0000
Message-ID: <288326.patch.e0138931b959@nixpkgs.nixlore.dev>
In-Reply-To: <288326@nixpkgs.nixlore.dev>
References: <288326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288326/commits/e0138931b959fbc2b99d74f7d4875400c5043ece
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bb/bbolt/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bb/bbolt/package.nix b/pkgs/by-name/bb/bbolt/package.nix
index 855699bdcff3..5dfe7fc87b10 100644
--- a/pkgs/by-name/bb/bbolt/package.nix
+++ b/pkgs/by-name/bb/bbolt/package.nix
@@ -1,4 +1,4 @@
-{ buildGoModule, fetchFromGitHub, lib }:
+{ buildGoModule, fetchFromGitHub, lib, nix-update-script }:
 buildGoModule rec {
   pname = "bbolt";
   version = "1.3.8";
@@ -14,6 +14,8 @@ buildGoModule rec {
 
   vendorHash = "sha256-QZcNDGFmEDWivIxGcgM8K4DjpETJmhWpNT7oDlfV2pc=";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     homepage = "https://github.com/etcd-io/${pname}";
     license = licenses.mit;
