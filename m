From: "Arne Keller" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytdl-sub: relax yt-dlp dependency
Date: Thu, 05 Dec 2024 13:33:17 +0000
Message-ID: <362078.patch.2b801c6f7d24@nixpkgs.nixlore.dev>
In-Reply-To: <362078@nixpkgs.nixlore.dev>
References: <362078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362078/commits/2b801c6f7d24577adf29b959ea941be5fec7a2bf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e181443fa0ef28c7cb1972caa793ef249f430364)
---
 pkgs/by-name/yt/ytdl-sub/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/yt/ytdl-sub/package.nix b/pkgs/by-name/yt/ytdl-sub/package.nix
index 7e3a59cdb392..a52d5b7557e6 100644
--- a/pkgs/by-name/yt/ytdl-sub/package.nix
+++ b/pkgs/by-name/yt/ytdl-sub/package.nix
@@ -15,6 +15,10 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-YMki+1rC726RtbZceoVbcpk/Gi3F81xxERQjpqLjn+A=";
   };
 
+  pythonRelaxDeps = [
+    "yt-dlp"
+  ];
+
   build-system = with python3Packages; [
     setuptools
     wheel
