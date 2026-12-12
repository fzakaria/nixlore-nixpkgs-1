From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] restream: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:04:31 +0000
Message-ID: <601249.patch.81ee7a7dd133@nixpkgs.nixlore.dev>
In-Reply-To: <601249@nixpkgs.nixlore.dev>
References: <601249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601249/commits/81ee7a7dd1336bf489b7f55858988ab8ca3e25f3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restream/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/re/restream/package.nix b/pkgs/by-name/re/restream/package.nix
index 295c9c9b00d9..036eb555cda5 100644
--- a/pkgs/by-name/re/restream/package.nix
+++ b/pkgs/by-name/re/restream/package.nix
@@ -4,6 +4,7 @@
   lz4,
   ffmpeg-full,
   fetchFromGitHub,
+  bashNonInteractive,
   openssh,
   netcat,
 }:
@@ -19,6 +20,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8YSZCekviquol0cggJPN60+PDCxcDxm42UKAgAC6YpU=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of bin/restream
+  buildInputs = [ bashNonInteractive ];
+
   dontConfigure = true;
   dontBuild = true;
 
