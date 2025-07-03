From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fixup! cli
Date: Thu, 03 Jul 2025 15:38:27 +0000
Message-ID: <422127.patch.779d4abe31e6@nixpkgs.nixlore.dev>
In-Reply-To: <422127@nixpkgs.nixlore.dev>
References: <422127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422127/commits/779d4abe31e6cbe23c81481357f55a1efb633590
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copyparty/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/co/copyparty/package.nix b/pkgs/by-name/co/copyparty/package.nix
index 240117bd45f6..2a79a30b83ee 100644
--- a/pkgs/by-name/co/copyparty/package.nix
+++ b/pkgs/by-name/co/copyparty/package.nix
@@ -3,6 +3,9 @@
   python3Packages,
   edition ? "ac",
   fetchurl,
+  withCfssl ? true,
+  cfssl,
+  ffmpeg,
 }:
 
 let
@@ -120,6 +123,11 @@ python3Packages.buildPythonApplication rec {
     pillow
   ]));
 
+  extraPath = (lib.optionals withCfssl [ cfssl ])
+    ++ (optionalsEd "ac" [ ffmpeg ]);
+
+  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath extraPath}" ];
+
   meta = {
     description = "turn almost any device into a file server";
     homepage = "https://github.com/9001/copyparty";
