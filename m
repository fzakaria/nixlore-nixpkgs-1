From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] vapoursynth: fix plugin interface on darwin
Date: Tue, 26 Nov 2024 12:12:47 +0000
Message-ID: <359263.patch.c50074fffdf4@nixpkgs.nixlore.dev>
In-Reply-To: <359263@nixpkgs.nixlore.dev>
References: <359263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359263/commits/c50074fffdf41f98a31a103893c972ba8ee4c986
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vapoursynth/plugin-interface.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vapoursynth/plugin-interface.nix b/pkgs/by-name/va/vapoursynth/plugin-interface.nix
index dcc7b6c909eb..a9abdd63abef 100644
--- a/pkgs/by-name/va/vapoursynth/plugin-interface.nix
+++ b/pkgs/by-name/va/vapoursynth/plugin-interface.nix
@@ -51,8 +51,13 @@ let
 
   ext = stdenv.hostPlatform.extensions.sharedLibrary;
 in
-if false then
-  vapoursynth
+if stdenv.hostPlatform.isDarwin then
+  vapoursynth.overrideAttrs (previousAttrs: {
+    pname = "vapoursynth-with-plugins";
+    configureFlags = (previousAttrs.configureFlags or [ ]) ++ [
+      "--with-plugindir=${pluginsEnv}/lib/vapoursynth"
+    ];
+  })
 else
   runCommand "${vapoursynth.name}-with-plugins"
     {
