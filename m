From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: add qtwayland to ensure wayland platform support
Date: Tue, 10 Sep 2024 14:48:26 +0000
Message-ID: <341028.patch.a72a7861d46c@nixpkgs.nixlore.dev>
In-Reply-To: <341028@nixpkgs.nixlore.dev>
References: <341028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341028/commits/a72a7861d46cbbcd8c38d77cd320d20708ac6e1c
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/lib/mk-kde-derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index b32e79295f6d..f6d5a6d8fe7c 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -111,7 +111,7 @@ in
       outputs = ["out" "dev" "devtools"];
 
       nativeBuildInputs = [cmake qt6.wrapQtAppsHook moveDevHook] ++ extraNativeBuildInputs;
-      buildInputs = [qt6.qtbase] ++ extraBuildInputs;
+      buildInputs = [qt6.qtbase qt6.qtwayland] ++ extraBuildInputs;
 
       # FIXME: figure out what to propagate here
       propagatedBuildInputs = deps ++ extraPropagatedBuildInputs;
