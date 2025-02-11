From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] paperlib: refactor
Date: Tue, 11 Feb 2025 03:48:41 +0000
Message-ID: <381053.patch.8fdfc49bfcbb@nixpkgs.nixlore.dev>
In-Reply-To: <381053@nixpkgs.nixlore.dev>
References: <381053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381053/commits/8fdfc49bfcbb1f9ab8db274f1f4bc3d053e5717c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperlib/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paperlib/package.nix b/pkgs/by-name/pa/paperlib/package.nix
index 61c7fca9818d..959fbf53e752 100644
--- a/pkgs/by-name/pa/paperlib/package.nix
+++ b/pkgs/by-name/pa/paperlib/package.nix
@@ -20,14 +20,14 @@ let
           hash = "sha256-2xbn9UWlcf37n9jZdZKyyevzsag6SW9YuQH/bYCRmLQ=";
         };
       }
-      .${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
+      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
   passthru = {
     inherit pname version src;
   };
 
   meta = {
-    homepage = "https://github.com/Future-Scholars/paperlib?";
+    homepage = "https://github.com/Future-Scholars/paperlib";
     description = "Open-source academic paper management tool";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ ByteSudoer ];
@@ -55,8 +55,10 @@ if stdenv.hostPlatform.isDarwin then
 
     installPhase = ''
       runHook preInstall
-      mkdir -p "$out/Applications"
+
+      mkdir -p $out/Applications
       mv Paperlib.app $out/Applications/
+
       runHook postInstall
     '';
   }
