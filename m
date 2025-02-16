From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] amdgpu_top: install tui desktop file
Date: Sun, 16 Feb 2025 18:13:56 +0000
Message-ID: <382631.patch.5470fadd4d6f@nixpkgs.nixlore.dev>
In-Reply-To: <382631@nixpkgs.nixlore.dev>
References: <382631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382631/commits/5470fadd4d6ff7e497ed867dc20017cbb1b2490b
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amdgpu_top/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amdgpu_top/package.nix b/pkgs/by-name/am/amdgpu_top/package.nix
index 215af4d14648..714a48ce4992 100644
--- a/pkgs/by-name/am/amdgpu_top/package.nix
+++ b/pkgs/by-name/am/amdgpu_top/package.nix
@@ -41,7 +41,8 @@ rustPlatform.buildRustPackage rec {
   ];
 
   postInstall = ''
-    install -D ./assets/${pname}.desktop -t $out/share/applications/
+    install -D ./assets/amdgpu_top.desktop -t $out/share/applications/
+    install -D ./assets/amdgpu_top-tui.desktop -t $out/share/applications/
   '';
 
   postFixup = ''
