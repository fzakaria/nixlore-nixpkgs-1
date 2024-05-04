From: "JJ" <git@toki.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] plasma6: move ffmpegthumbs to optional, clarify comments
Date: Sat, 04 May 2024 21:55:38 +0000
Message-ID: <309127.patch.d9443cb26b58@nixpkgs.nixlore.dev>
In-Reply-To: <309127@nixpkgs.nixlore.dev>
References: <309127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309127/commits/d9443cb26b5817427abd61deb1b8aef94a2fb94b
X-GitHub-Login: omentic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/plasma6.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index 43f6b3a6485a..1dc1c00a40be 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -75,7 +75,7 @@ in {
         kio # provides helper service + a bunch of other stuff
         kio-admin # managing files as admin
         kio-extras # stuff for MTP, AFC, etc
-        kio-fuse # fuse interaction
+        kio-fuse # fuse interface for KIO
         kpackage # provides kpackagetool tool
         kservice # provides kbuildsycoca6 tool
         kwallet # provides helper service
@@ -97,13 +97,12 @@ in {
         kwrited # wall message proxy, not to be confused with kwrite
         baloo # system indexer
         milou # search engine atop baloo
-        ffmpegthumbs # video thumbnailer
         kdegraphics-thumbnailers # pdf etc thumbnailer
         polkit-kde-agent-1 # polkit auth ui
         plasma-desktop
         plasma-workspace
         drkonqi # crash handler
-        kde-inotify-survey # handles running out of inodes
+        kde-inotify-survey # warns the user on low inotifywatch limits
 
         # Application integration
         libplasma # provides Kirigami platform theme
@@ -147,6 +146,7 @@ in {
         dolphin
         dolphin-plugins
         spectacle
+        ffmpegthumbs
       ];
     in
       requiredPackages
