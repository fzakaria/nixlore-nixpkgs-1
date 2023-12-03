From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] pango: fix update version policy
Date: Sun, 03 Dec 2023 12:55:56 +0000
Message-ID: <271860.patch.d1c25eec7629@nixpkgs.nixlore.dev>
In-Reply-To: <271860@nixpkgs.nixlore.dev>
References: <271860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271860/commits/d1c25eec7629f3cc6e414a3d11b525474645c4b2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/pango#versioning
(cherry picked from commit 3f6f7d6addc3357b24cee5b1a874e5587bafadbe)
---
 pkgs/development/libraries/pango/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index 43f2eae80935..0fae50cdbfed 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -94,7 +94,6 @@ stdenv.mkDerivation rec {
   passthru = {
     updateScript = gnome.updateScript {
       packageName = pname;
-      versionPolicy = "odd-unstable";
       # 1.90 is alpha for API 2.
       freeze = "1.90.0";
     };
