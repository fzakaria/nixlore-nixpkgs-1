From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nb-cli: unbreak by relaxin watchfiles
Date: Fri, 02 May 2025 17:49:00 +0000
Message-ID: <403695.patch.2352b85c4377@nixpkgs.nixlore.dev>
In-Reply-To: <403695@nixpkgs.nixlore.dev>
References: <403695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403695/commits/2352b85c437736a0c5841c27f90911e15400bc35
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nb-cli/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/nb/nb-cli/package.nix b/pkgs/by-name/nb/nb-cli/package.nix
index 12d6456359c3..50b7d63c0ba5 100644
--- a/pkgs/by-name/nb/nb-cli/package.nix
+++ b/pkgs/by-name/nb/nb-cli/package.nix
@@ -17,6 +17,10 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-HZey1RVpx/fHNxdEue1LczYbwYUxEb3i3fHpkKHhn+8=";
   };
 
+  pythonRelaxDeps = [
+    "watchfiles"
+  ];
+
   build-system = [
     python3.pkgs.babel
     python3.pkgs.pdm-backend
