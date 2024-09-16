From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nix-enter: add meta
Date: Mon, 16 Sep 2024 14:47:42 +0000
Message-ID: <342320.patch.95d652982dfb@nixpkgs.nixlore.dev>
In-Reply-To: <342320@nixpkgs.nixlore.dev>
References: <342320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342320/commits/95d652982dfbe623802834d2ded878c92c113613
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-enter/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-enter/package.nix b/pkgs/by-name/ni/nixos-enter/package.nix
index a548eed4092e..38fe2de663fd 100644
--- a/pkgs/by-name/ni/nixos-enter/package.nix
+++ b/pkgs/by-name/ni/nixos-enter/package.nix
@@ -24,5 +24,11 @@ substituteAll {
     installManPage ${./nixos-enter.8}
   '';
 
-  meta.mainProgram = "nixos-enter";
+  meta = {
+    description = "Run a command in a NixOS chroot environment";
+    homepage = "https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/ni/nixos-install";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "nixos-enter";
+  };
 }
