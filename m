From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] standardnotes: use electron_43
Date: Tue, 01 Dec 2026 14:28:08 +0000
Message-ID: <596127.patch.31728e9996aa@nixpkgs.nixlore.dev>
In-Reply-To: <596127@nixpkgs.nixlore.dev>
References: <596127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596127/commits/31728e9996aaf4ece58a02177d3fae2b8d4d15b5
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/standardnotes/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/standardnotes/package.nix b/pkgs/by-name/st/standardnotes/package.nix
index f04bb2dbbbd5..c32f5b7bc3f4 100644
--- a/pkgs/by-name/st/standardnotes/package.nix
+++ b/pkgs/by-name/st/standardnotes/package.nix
@@ -4,7 +4,8 @@
   fetchurl,
   dpkg,
   makeWrapper,
-  electron,
+  # newer versions crash the renderer ("Buffer is not defined")
+  electron_43,
   libsecret,
   asar,
   python3,
@@ -15,6 +16,8 @@
 
 let
 
+  electron = electron_43;
+
   srcjson = builtins.fromJSON (builtins.readFile ./src.json);
 
   throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
