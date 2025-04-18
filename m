From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jrnl: fix build
Date: Fri, 18 Apr 2025 15:02:12 +0000
Message-ID: <399763.patch.8fa3ec812ae7@nixpkgs.nixlore.dev>
In-Reply-To: <399763@nixpkgs.nixlore.dev>
References: <399763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399763/commits/8fa3ec812ae7fbda988734ece51a140f071830c5
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.rich was updated to 14.0.0 in #395156, and jrnl requires
rich < 14, but the new version did not break anything.
---
 pkgs/by-name/jr/jrnl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/jr/jrnl/package.nix b/pkgs/by-name/jr/jrnl/package.nix
index c60e20d95751..3d0113ed4aa1 100644
--- a/pkgs/by-name/jr/jrnl/package.nix
+++ b/pkgs/by-name/jr/jrnl/package.nix
@@ -41,6 +41,8 @@ python3.pkgs.buildPythonApplication rec {
     rich
   ];
 
+  pythonRelaxDeps = [ "rich" ];
+
   nativeCheckInputs = with python3.pkgs; [
     pytest-bdd
     pytest-xdist
