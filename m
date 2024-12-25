From: "Philip Abernethy" <gitlab.rddlf@slmails.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] goverlay: delete find-xdg-data-dirs.patch
Date: Wed, 25 Dec 2024 21:24:40 +0000
Message-ID: <368202.patch.f6fa10a460ff@nixpkgs.nixlore.dev>
In-Reply-To: <368202@nixpkgs.nixlore.dev>
References: <368202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368202/commits/f6fa10a460ff9f4454ef660336c7166a3401fa3a
X-GitHub-Login: Chais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../goverlay/find-xdg-data-files.patch        | 40 -------------------
 1 file changed, 40 deletions(-)
 delete mode 100644 pkgs/tools/graphics/goverlay/find-xdg-data-files.patch

diff --git a/pkgs/tools/graphics/goverlay/find-xdg-data-files.patch b/pkgs/tools/graphics/goverlay/find-xdg-data-files.patch
deleted file mode 100644
index 17ba9ed1140e..000000000000
--- a/pkgs/tools/graphics/goverlay/find-xdg-data-files.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-diff --git a/overlayunit.pas b/overlayunit.pas
-index 97a088d..4c42414 100644
---- a/overlayunit.pas
-+++ b/overlayunit.pas
-@@ -5007,7 +5007,7 @@ begin
-    //Determine Mangohud dependency status
- 
-           //locate MangoHud and store result in tmp folder
--          RunCommand('bash -c ''find /usr/share/vulkan/implicit_layer.d/MangoHud.json >> /tmp/goverlay/dependency_mangohud''', s);
-+          RunCommand('bash -c ''find-xdg-data-files vulkan/implicit_layer.d/MangoHud.json >> /tmp/goverlay/dependency_mangohud''', s);
- 
-           // Assign Text file dependency_mangohud to variable mangohudVAR
-           AssignFile(mangohudVAR, '/tmp/goverlay/dependency_mangohud');
-@@ -5016,7 +5016,7 @@ begin
-           CloseFile(mangohudVAR);
- 
-           // Read String and store value on mangohuddependencyVALUE based on result
--          if mangohudSTR = '/usr/share/vulkan/implicit_layer.d/MangoHud.json' then
-+          if mangohudSTR <> '' then
-           mangohuddependencyVALUE := 1
-           else
-           mangohuddependencyVALUE := 0;
-@@ -5025,7 +5025,7 @@ begin
-    //Determine vkBasalt dependency staus
- 
-            //locate vkBasalt and store result in tmp folder
--           RunCommand('bash -c ''find /usr/share/vulkan/implicit_layer.d/vkBasalt.json >> /tmp/goverlay/dependency_vkbasalt''', s);
-+           RunCommand('bash -c ''find-xdg-data-files vulkan/implicit_layer.d/vkBasalt.json >> /tmp/goverlay/dependency_vkbasalt''', s);
- 
-            // Assign Text file dependency_mangohud to variable mangohudVAR
-            AssignFile(vkbasaltVAR, '/tmp/goverlay/dependency_vkbasalt');
-@@ -5034,7 +5034,7 @@ begin
-            CloseFile(vkbasaltVAR);
- 
-            // Read String and store value on vkbasaltdependencyVALUE based on result
--           if vkbasaltSTR = '/usr/share/vulkan/implicit_layer.d/vkBasalt.json' then
-+           if vkbasaltSTR <> '' then
-            vkbasaltdependencyVALUE := 1
-            else
-            vkbasaltdependencyVALUE := 0;
