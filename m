From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/41] amdgpu_top: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:14 +0000
Message-ID: <574150.patch.eaf6b949486e@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/eaf6b949486ea0c0d9c926c61da6ff19e086a539
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/am/amdgpu_top/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/am/amdgpu_top/package.nix b/pkgs/by-name/am/amdgpu_top/package.nix
index 5764e00b78ed..c00e5fc60af5 100644
--- a/pkgs/by-name/am/amdgpu_top/package.nix
+++ b/pkgs/by-name/am/amdgpu_top/package.nix
@@ -42,6 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     install -D ./assets/amdgpu_top.desktop -t $out/share/applications/
     install -D ./assets/amdgpu_top-tui.desktop -t $out/share/applications/
+    install -Dm644 ./assets/io.github.umio_yasuno.amdgpu_top.metainfo.xml -t $out/share/metainfo
   '';
 
   postFixup = ''
