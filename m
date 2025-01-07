From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mypaint: disable tests
Date: Tue, 07 Jan 2025 07:52:58 +0000
Message-ID: <371714.patch.129529b07dbb@nixpkgs.nixlore.dev>
In-Reply-To: <371714@nixpkgs.nixlore.dev>
References: <371714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371714/commits/129529b07dbbdcca7d0182a3fe22ff885b250fe7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fcfea6f887f17783c311b4c7635326ad668f9f60)
---
 pkgs/by-name/my/mypaint/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/my/mypaint/package.nix b/pkgs/by-name/my/mypaint/package.nix
index c9ff4b251bb2..1bd95b060598 100644
--- a/pkgs/by-name/my/mypaint/package.nix
+++ b/pkgs/by-name/my/mypaint/package.nix
@@ -130,6 +130,10 @@ buildPythonApplication rec {
     runHook postInstall
   '';
 
+  # tests require unmaintained and removed nose, it should switch to pytest
+  # https://github.com/mypaint/mypaint/issues/1191
+  doCheck = false;
+
   checkPhase = ''
     runHook preCheck
 
