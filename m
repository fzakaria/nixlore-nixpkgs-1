From: "Manuel Mendez" <github@i.m.mmlb.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flent: Add passthru.updateScript
Date: Wed, 04 Dec 2024 02:55:36 +0000
Message-ID: <361633.patch.f9224197450f@nixpkgs.nixlore.dev>
In-Reply-To: <361633@nixpkgs.nixlore.dev>
References: <361633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361633/commits/f9224197450fa4a29c8ee2721d2d8c36cbaef3cf
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flent/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fl/flent/package.nix b/pkgs/by-name/fl/flent/package.nix
index b585dc0aa8d6..9157d4cf28ba 100644
--- a/pkgs/by-name/fl/flent/package.nix
+++ b/pkgs/by-name/fl/flent/package.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   procps,
   qt5,
+  nix-update-script,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "flent";
@@ -42,6 +43,7 @@ python3Packages.buildPythonApplication rec {
     )
   '';
 
+  passthru.updateScript = nix-update-script { };
   meta = {
     description = "FLExible Network Tester";
     homepage = "https://flent.org";
