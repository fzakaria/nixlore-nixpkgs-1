From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/41] noriskclient-launcher-unwrapped: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:37 +0000
Message-ID: <574150.patch.ca2b315dded8@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/ca2b315dded885e557105c66ab1c26311177641d
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix b/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
index 57e1922a08a6..b41bba52d750 100644
--- a/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
@@ -75,6 +75,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --set-key="Categories" --set-value="Game" \
       --set-key="Keywords" --set-value="nrc;minecraft;mc;" \
         $out/share/applications/NoRisk\ Launcher.desktop
+
+    install -Dm644 packaging/gg.norisk.NoRiskClientLauncherV3.metainfo.xml -t $out/share/metainfo
   '';
 
   # Tests will fail to link and will error on a lot of undefined symbols.
