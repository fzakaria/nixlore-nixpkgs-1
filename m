From: "alper-han" <89567766+alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update default.nix
Date: Thu, 27 Feb 2025 16:10:07 +0000
Message-ID: <385583.patch.72fced4470a4@nixpkgs.nixlore.dev>
In-Reply-To: <385583@nixpkgs.nixlore.dev>
References: <385583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385583/commits/72fced4470a496bb3f9d9fda5516d4630f67299c
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/r8125/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/r8125/default.nix b/pkgs/os-specific/linux/r8125/default.nix
index 7fc0285cef13..3c5a39c21f05 100644
--- a/pkgs/os-specific/linux/r8125/default.nix
+++ b/pkgs/os-specific/linux/r8125/default.nix
@@ -7,7 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "r8125";
+  # On update please verify (using `diff -r`) that the source matches the
+  # realtek version.
   version = "9.015.00";
+
+  # This is a mirror. The original website[1] doesn't allow non-interactive
+  # downloads, instead emailing you a download link.
+  # [1] https://www.realtek.com/Download/List?cate_id=584
   src = fetchFromGitHub {
     owner = "notpeelz";
     repo = "r8125";
