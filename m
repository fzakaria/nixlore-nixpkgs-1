From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyatag: prevent auto updates
Date: Wed, 04 Dec 2024 03:05:58 +0000
Message-ID: <361634.patch.7d675ed140c7@nixpkgs.nixlore.dev>
In-Reply-To: <361634@nixpkgs.nixlore.dev>
References: <361634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361634/commits/7d675ed140c7483eef80ef96a23ea3238f75e0ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyatag/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyatag/default.nix b/pkgs/development/python-modules/pyatag/default.nix
index 6e427cabe802..3b2740f1a744 100644
--- a/pkgs/development/python-modules/pyatag/default.nix
+++ b/pkgs/development/python-modules/pyatag/default.nix
@@ -34,6 +34,7 @@ buildPythonPackage rec {
   ];
 
   # it would use the erroneous tag 3.5.1
+  # nixpkgs-update: no auto update
   passthru.skipBulkUpdate = true;
 
   meta = with lib; {
