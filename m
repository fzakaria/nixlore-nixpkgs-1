From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remind: ignore beta versions in updateScript
Date: Mon, 16 Dec 2024 08:57:01 +0000
Message-ID: <365538.patch.492b9ddcce45@nixpkgs.nixlore.dev>
In-Reply-To: <365538@nixpkgs.nixlore.dev>
References: <365538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365538/commits/492b9ddcce4573089a00ad81ecb8e7572b7fb39d
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remind/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/remind/package.nix b/pkgs/by-name/re/remind/package.nix
index d0cd03d6329f..751b418c59d2 100644
--- a/pkgs/by-name/re/remind/package.nix
+++ b/pkgs/by-name/re/remind/package.nix
@@ -48,7 +48,9 @@ tcl.mkTclDerivation rec {
     "-DHAVE_UNSETENV"
   ]);
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = gitUpdater {
+    ignoredVersions = "-BETA";
+  };
 
   meta = with lib; {
     homepage = "https://dianne.skoll.ca/projects/remind/";
