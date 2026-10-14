From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/41] zed-editor: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:52 +0000
Message-ID: <574150.patch.20f270033295@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/20f27003329576edf9bde47f15d37a6bd6ebbb5f
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/ze/zed-editor/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 8b55d77477a1..6a7303b88dbb 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -304,6 +304,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mkdir -p "$out/share/applications"
       ${lib.getExe envsubst} < "crates/zed/resources/zed.desktop.in" > "$out/share/applications/dev.zed.Zed.desktop"
     )
+
+    # extracted from crates/zed/resources/flatpak/manifest-template.json and script/flatpak/bundle-flatpak
+    (
+      export APP_ID="dev.zed.Zed"
+      export APP_NAME="Zed"
+      export BRANDING_LIGHT="#99c1f1"
+      export BRANDING_DARK="#1a5fb4"
+      metainfo="$out/share/metainfo/$APP_ID.metainfo.xml"
+      mkdir -p "$out/share/metainfo"
+      ${lib.getExe envsubst} < "crates/zed/resources/flatpak/zed.metainfo.xml.in" > "$metainfo"
+      substituteInPlace "$metainfo" --replace-fail '@release_info@' "$(< crates/zed/resources/flatpak/release-info/${channel})"
+    )
   ''
   + lib.optionalString buildRemoteServer ''
     install -Dm755 $release_target/remote-server $remote_server/bin/${finalAttrs.remoteServerExecutableName}
