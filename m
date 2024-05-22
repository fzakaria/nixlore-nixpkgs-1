From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bump
Date: Wed, 22 May 2024 10:37:03 +0000
Message-ID: <313638.patch.34fff9e51160@nixpkgs.nixlore.dev>
In-Reply-To: <313638@nixpkgs.nixlore.dev>
References: <313638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313638/commits/34fff9e5116042ff0f8d73f2b70f9add7e2080ce
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siyuan/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
index 4990ed64b18a..1c56c3d087be 100644
--- a/pkgs/by-name/si/siyuan/package.nix
+++ b/pkgs/by-name/si/siyuan/package.nix
@@ -104,6 +104,11 @@ stdenv.mkDerivation (finalAttrs: {
     # remove prebuilt pandoc archives
     rm -r pandoc
 
+    substituteInPlace electron-builder-darwin.yml \
+        --replace-fail 'provisioningProfile: "../../SiYuan.provisionprofile"' "" \
+        --replace-fail 'entitlements: "../../entitlements.mas.plist"' "" \
+        --replace-fail 'entitlementsInherit: "../../entitlements.mas.plist"' ""
+
     # link kernel into the correct starting place so that electron-builder can copy it to it's final location
     mkdir kernel-${platformId}
     ln -s ${finalAttrs.kernel}/bin/kernel kernel-${platformId}/SiYuan-Kernel
