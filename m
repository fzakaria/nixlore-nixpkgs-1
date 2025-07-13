From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] meson: use pyproject = true
Date: Sun, 13 Jul 2025 20:45:43 +0000
Message-ID: <424913.patch.20abb9c7f452@nixpkgs.nixlore.dev>
In-Reply-To: <424913@nixpkgs.nixlore.dev>
References: <424913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424913/commits/20abb9c7f452fd7616e65cd1146982060ff1792c
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meson/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index f0f5792442d0..84f8de2e84bd 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -20,7 +20,7 @@ in
 python3Packages.buildPythonApplication rec {
   pname = "meson";
   version = "1.8.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mesonbuild";
@@ -88,6 +88,8 @@ python3Packages.buildPythonApplication rec {
     else
       null;
 
+  build-system = [ python3Packages.setuptools ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   nativeCheckInputs =
