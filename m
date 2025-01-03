From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mypaint: disable tests
Date: Fri, 03 Jan 2025 00:28:18 +0000
Message-ID: <370433.patch.fcfea6f887f1@nixpkgs.nixlore.dev>
In-Reply-To: <370433@nixpkgs.nixlore.dev>
References: <370433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370433/commits/fcfea6f887f17783c311b4c7635326ad668f9f60
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
