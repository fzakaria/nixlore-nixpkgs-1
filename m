From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sddm: wrap with strictDeps
Date: Thu, 19 Jun 2025 08:05:42 +0000
Message-ID: <418103.patch.191706ad58f6@nixpkgs.nixlore.dev>
In-Reply-To: <418103@nixpkgs.nixlore.dev>
References: <418103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418103/commits/191706ad58f6fac3b445cc5275fc78a88c5fc248
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't want native dependencies (particularly qdoc)
leaking into this.
---
 pkgs/applications/display-managers/sddm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
index bbddc99731fc..23ba6006d737 100644
--- a/pkgs/applications/display-managers/sddm/default.nix
+++ b/pkgs/applications/display-managers/sddm/default.nix
@@ -21,6 +21,8 @@ runCommand "sddm-wrapped"
       ++ lib.optional (withWayland && withLayerShellQt) layer-shell-qt;
     nativeBuildInputs = [ wrapQtAppsHook ];
 
+    strictDeps = true;
+
     passthru = {
       inherit unwrapped;
       inherit (unwrapped.passthru) tests;
