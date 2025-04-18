From: "Daniel Barter" <danielbarter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: disable building documentation when perlSupport is false
Date: Fri, 18 Apr 2025 19:06:24 +0000
Message-ID: <399824.patch.0a7f2a2e11f5@nixpkgs.nixlore.dev>
In-Reply-To: <399824@nixpkgs.nixlore.dev>
References: <399824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399824/commits/0a7f2a2e11f5cf799f11e9ec3d89e7bfa369674f
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 974d878f264b..c768bbcc4c04 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -37,7 +37,7 @@
   nlsSupport ? true,
   osxkeychainSupport ? stdenv.hostPlatform.isDarwin,
   guiSupport ? false,
-  withManual ? true,
+  withManual ? perlSupport,
   pythonSupport ? true,
   withpcre2 ? true,
   sendEmailSupport ? perlSupport,
