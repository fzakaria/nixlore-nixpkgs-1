From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildHomeAssistantComponent: fix install with patches applied
Date: Sat, 25 Nov 2023 16:41:23 +0000
Message-ID: <269940.patch.8c87a98ce1e8@nixpkgs.nixlore.dev>
In-Reply-To: <269940@nixpkgs.nixlore.dev>
References: <269940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269940/commits/8c87a98ce1e8850faee64a0a540acff233b66bd2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing from `$src` will always copy the unmodified source tree, as it
appears in the /nix/store. This prevents the application of patches.
---
 pkgs/servers/home-assistant/build-custom-component/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/build-custom-component/default.nix b/pkgs/servers/home-assistant/build-custom-component/default.nix
index 05b7c2d4b039..5a6e76deb413 100644
--- a/pkgs/servers/home-assistant/build-custom-component/default.nix
+++ b/pkgs/servers/home-assistant/build-custom-component/default.nix
@@ -23,7 +23,7 @@ home-assistant.python.pkgs.buildPythonPackage (
       runHook preInstall
 
       mkdir $out
-      cp -r $src/custom_components/ $out/
+      cp -r ./custom_components/ $out/
 
       runHook postInstall
     '';
