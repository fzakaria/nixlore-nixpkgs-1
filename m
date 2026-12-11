From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] opendungeons: fix crashes when starting another game
Date: Fri, 11 Dec 2026 15:51:53 +0000
Message-ID: <600860.patch.f471211d18ea@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/f471211d18ea5c0d08f4415b5afb22e77b7893da
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../op/opendungeons/fix-minimap-crashes.patch | 68 +++++++++++++++++++
 pkgs/by-name/op/opendungeons/package.nix      |  3 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/op/opendungeons/fix-minimap-crashes.patch

diff --git a/pkgs/by-name/op/opendungeons/fix-minimap-crashes.patch b/pkgs/by-name/op/opendungeons/fix-minimap-crashes.patch
new file mode 100644
index 000000000000..e3cc8c2e4da0
--- /dev/null
+++ b/pkgs/by-name/op/opendungeons/fix-minimap-crashes.patch
@@ -0,0 +1,68 @@
+From 870ff4ef74a902c688a040cfbdaca29c7baf3702 Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Wed, 2 Dec 2026 14:15:07 -0300
+Subject: [PATCH] minimap: fix crash when starting another game
+
+The camera scene node was never destroyed, so creating it again for the
+second game threw an exception.
+
+The texture name was reused too. CEGUI can keep the texture of the previous
+game alive until after the new one is created, and Ogre destroys render
+targets by name, so releasing the old texture destroyed the render target
+of the new one. Give each texture its own name.
+
+Assisted-by: Claude Code (claude-opus-5-5)
+---
+ source/gamemap/MiniMapCamera.cpp | 9 +++++++--
+ source/gamemap/MiniMapCamera.h   | 3 +++
+ 2 files changed, 10 insertions(+), 2 deletions(-)
+
+diff --git a/source/gamemap/MiniMapCamera.cpp b/source/gamemap/MiniMapCamera.cpp
+index 7a55a21a..f1f96527 100644
+--- a/source/gamemap/MiniMapCamera.cpp
++++ b/source/gamemap/MiniMapCamera.cpp
+@@ -53,6 +53,8 @@ static const Ogre::Real CAM_HEIGHT = NB_TILES_DISPLAYED_IN_MINIMAP * 0.5f / Ogre
+ static const Ogre::uint TEXTURE_SIZE = 512;
+ static const Ogre::Real MIN_TIME_REFRESH_SECS = 0.5;
+ 
++uint32_t MiniMapCamera::mTextureUniqueNumber = 0;
++
+ MiniMapCamera::MiniMapCamera(CEGUI::Window* miniMapWindow) :
+     mMiniMapWindow(miniMapWindow),
+     mGameMap(*ODFrameListener::getSingleton().getClientGameMap()),
+@@ -64,8 +66,10 @@ MiniMapCamera::MiniMapCamera(CEGUI::Window* miniMapWindow) :
+     mMapX(mGameMap.getMapSizeX()),
+     mMapY(mGameMap.getMapSizeY()),
+     mElapsedTime(MIN_TIME_REFRESH_SECS),
++    // CEGUI may release the texture of the previous game after this one is created.
++    // As Ogre destroys render targets by name, the name must not be reused.
+     mMiniMapOgreTexture(Ogre::TextureManager::getSingletonPtr()->createManual(
+-            "miniMapOgreTexture",
++            "miniMapOgreTexture" + Helper::toString(++mTextureUniqueNumber),
+             Ogre::ResourceGroupManager::DEFAULT_RESOURCE_GROUP_NAME,
+             Ogre::TEX_TYPE_2D,
+             TEXTURE_SIZE, TEXTURE_SIZE, 0, Ogre::PF_R8G8B8,
+@@ -121,7 +125,8 @@ MiniMapCamera::~MiniMapCamera()
+     rt->removeAllListeners();
+     Ogre::SceneManager* sceneManager = RenderManager::getSingleton().getSceneManager();
+     sceneManager->destroyCamera(mMiniMapCam);
+-    Ogre::TextureManager::getSingletonPtr()->remove("miniMapOgreTexture");
++    sceneManager->destroySceneNode(mMiniMapCamNode);
++    Ogre::TextureManager::getSingletonPtr()->remove(mMiniMapOgreTexture);
+     CEGUI::ImageManager::getSingletonPtr()->destroy("MiniMapImageset");
+     CEGUI::System::getSingletonPtr()->getRenderer()->destroyTexture("miniMapTextureGui");
+ }
+diff --git a/source/gamemap/MiniMapCamera.h b/source/gamemap/MiniMapCamera.h
+index 7918ae96..c475637b 100644
+--- a/source/gamemap/MiniMapCamera.h
++++ b/source/gamemap/MiniMapCamera.h
+@@ -52,6 +52,9 @@ public:
+     virtual void postRenderTargetUpdate(const Ogre::RenderTargetEvent& rte) override;
+ 
+ private:
++    //! \brief Used to give the texture of each minimap its own name
++    static uint32_t mTextureUniqueNumber;
++
+     CEGUI::Window* mMiniMapWindow;
+ 
+     GameMap& mGameMap;
diff --git a/pkgs/by-name/op/opendungeons/package.nix b/pkgs/by-name/op/opendungeons/package.nix
index 09b2e2493950..8529720e1726 100644
--- a/pkgs/by-name/op/opendungeons/package.nix
+++ b/pkgs/by-name/op/opendungeons/package.nix
@@ -45,6 +45,9 @@ stdenv.mkDerivation {
   patches = [
     ./cmakepaths.patch
     ./fix_link_date_time.patch
+    # fix crashes when starting another game without quitting
+    # https://github.com/paroj/OpenDungeons/pull/1
+    ./fix-minimap-crashes.patch
   ];
 
   # source/utils/StackTraceUnix.cpp:122:2: error: #error Unsupported architecture.
