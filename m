From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rstudio: fix .desktop file by properly escaping use of cmake variable
Date: Sat, 24 May 2025 10:26:24 +0000
Message-ID: <410472.patch.06fc009d1919@nixpkgs.nixlore.dev>
In-Reply-To: <410472@nixpkgs.nixlore.dev>
References: <410472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410472/commits/06fc009d19195dde0017b6e599d6693f93f8680c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a22a61f6bcc5320ee2ec59b988ed089758c8427b)
---
 pkgs/applications/editors/rstudio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
index a5f327e5a5fc..ff70de589826 100644
--- a/pkgs/applications/editors/rstudio/default.nix
+++ b/pkgs/applications/editors/rstudio/default.nix
@@ -163,7 +163,7 @@ stdenv.mkDerivation rec {
   postPatch = ''
     # fix .desktop Exec field
     substituteInPlace src/node/desktop/resources/freedesktop/rstudio.desktop.in \
-      --replace-fail "''${CMAKE_INSTALL_PREFIX}/rstudio" "rstudio"
+      --replace-fail "\''${CMAKE_INSTALL_PREFIX}/rstudio" "rstudio"
 
     # set install path of freedesktop files
     substituteInPlace src/node/desktop/CMakeLists.txt \
