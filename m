From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/42] nvidia-system-monitor-qt: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:50 +0000
Message-ID: <579597.patch.931ce76e2015@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/931ce76e2015916fd91d62f26bd35df5212aeec7
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091950.kBqjESVjTOQVE2OI_ydOU4RXr8OJUmA-biqOLw6jXcY@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/nv/nvidia-system-monitor-qt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nv/nvidia-system-monitor-qt/package.nix b/pkgs/by-name/nv/nvidia-system-monitor-qt/package.nix
index 76c9403b1721..f6ef051c296c 100644
--- a/pkgs/by-name/nv/nvidia-system-monitor-qt/package.nix
+++ b/pkgs/by-name/nv/nvidia-system-monitor-qt/package.nix
@@ -51,6 +51,7 @@ stdenv.mkDerivation rec {
 
     install -Dm755 qnvsm $out/bin/qnvsm
     install -Dm644 $src/icon.png $out/share/icons/hicolor/512x512/apps/qnvsm.png
+    install -Dm644 $src/package/flatpak/io.github.congard.qnvsm.metainfo.xml -t $out/share/metainfo
 
     runHook postInstall
   '';
