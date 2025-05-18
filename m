From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] racket, racket-minimal: specify meta.sourceProvenance
Date: Sun, 18 May 2025 04:14:29 +0000
Message-ID: <408242.patch.a8d0fd7e40a2@nixpkgs.nixlore.dev>
In-Reply-To: <408242@nixpkgs.nixlore.dev>
References: <408242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408242/commits/a8d0fd7e40a2368dcb88296b0c52bd0e8116b9a4
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/racket/minimal.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ra/racket/minimal.nix b/pkgs/by-name/ra/racket/minimal.nix
index 8d85729c2a58..498ac889ae29 100644
--- a/pkgs/by-name/ra/racket/minimal.nix
+++ b/pkgs/by-name/ra/racket/minimal.nix
@@ -173,6 +173,10 @@ stdenv.mkDerivation (finalAttrs: {
       asl20
       mit
     ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+    ];
     maintainers = with lib.maintainers; [ rc-zb ];
     mainProgram = "racket";
     platforms = lib.platforms.all;
