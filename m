From: "360ied" <19516527+360ied@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] merge both patch files
Date: Wed, 13 Dec 2023 15:00:57 +0000
Message-ID: <273995.patch.ebc761737e91@nixpkgs.nixlore.dev>
In-Reply-To: <273995@nixpkgs.nixlore.dev>
References: <273995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273995/commits/ebc761737e91b7c9a87a41bdda976f7ac137e1d0
X-GitHub-Login: 360ied
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/endless-sky/default.nix  |  1 -
 pkgs/games/endless-sky/fixes.patch  | 40 +++++++++++++++++++++++++++++
 pkgs/games/endless-sky/fixes2.patch | 40 -----------------------------
 3 files changed, 40 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/games/endless-sky/fixes2.patch

diff --git a/pkgs/games/endless-sky/default.nix b/pkgs/games/endless-sky/default.nix
index c661c7324c52..9a3e86117cef 100644
--- a/pkgs/games/endless-sky/default.nix
+++ b/pkgs/games/endless-sky/default.nix
@@ -24,7 +24,6 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./fixes.patch
-    ./fixes2.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/games/endless-sky/fixes.patch b/pkgs/games/endless-sky/fixes.patch
index e6163ff6d900..b6f330eca442 100644
--- a/pkgs/games/endless-sky/fixes.patch
+++ b/pkgs/games/endless-sky/fixes.patch
@@ -11,3 +11,43 @@ index 48fd080..419b40d 100644
  
  # Install the desktop file:
  env.Install("$DESTDIR$PREFIX/share/applications", "endless-sky.desktop")
+diff --git a/source/Files.cpp b/source/Files.cpp
+index de27023e..4225051f 100644
+--- a/source/Files.cpp
++++ b/source/Files.cpp
+@@ -108,32 +108,9 @@ void Files::Init(const char * const *argv)
+ 		resources = str;
+ 		SDL_free(str);
+ 	}
+-#if defined _WIN32
+-	FixWindowsSlashes(resources);
+-#endif
+-	if(resources.back() != '/')
+-		resources += '/';
+-#if defined __linux__ || defined __FreeBSD__ || defined __DragonFly__
+-	// Special case, for Linux: the resource files are not in the same place as
+-	// the executable, but are under the same prefix (/usr or /usr/local).
+-	static const string LOCAL_PATH = "/usr/local/";
+-	static const string STANDARD_PATH = "/usr/";
+-	static const string RESOURCE_PATH = "share/games/endless-sky/";
+-	if(!resources.compare(0, LOCAL_PATH.length(), LOCAL_PATH))
+-		resources = LOCAL_PATH + RESOURCE_PATH;
+-	else if(!resources.compare(0, STANDARD_PATH.length(), STANDARD_PATH))
+-		resources = STANDARD_PATH + RESOURCE_PATH;
+-#endif
+-	// If the resources are not here, search in the directories containing this
+-	// one. This allows, for example, a Mac app that does not actually have the
+-	// resources embedded within it.
+-	while(!Exists(resources + "credits.txt"))
+-	{
+-		size_t pos = resources.rfind('/', resources.length() - 2);
+-		if(pos == string::npos || pos == 0)
+-			throw runtime_error("Unable to find the resource directories!");
+-		resources.erase(pos + 1);
+-	}
++
++	resources = "%NIXPKGS_RESOURCES_PATH%";
++
+ 	dataPath = resources + "data/";
+ 	imagePath = resources + "images/";
+ 	soundPath = resources + "sounds/";
diff --git a/pkgs/games/endless-sky/fixes2.patch b/pkgs/games/endless-sky/fixes2.patch
deleted file mode 100644
index 089e063d174c..000000000000
--- a/pkgs/games/endless-sky/fixes2.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-diff --git a/source/Files.cpp b/source/Files.cpp
-index de27023e..4225051f 100644
---- a/source/Files.cpp
-+++ b/source/Files.cpp
-@@ -108,32 +108,9 @@ void Files::Init(const char * const *argv)
- 		resources = str;
- 		SDL_free(str);
- 	}
--#if defined _WIN32
--	FixWindowsSlashes(resources);
--#endif
--	if(resources.back() != '/')
--		resources += '/';
--#if defined __linux__ || defined __FreeBSD__ || defined __DragonFly__
--	// Special case, for Linux: the resource files are not in the same place as
--	// the executable, but are under the same prefix (/usr or /usr/local).
--	static const string LOCAL_PATH = "/usr/local/";
--	static const string STANDARD_PATH = "/usr/";
--	static const string RESOURCE_PATH = "share/games/endless-sky/";
--	if(!resources.compare(0, LOCAL_PATH.length(), LOCAL_PATH))
--		resources = LOCAL_PATH + RESOURCE_PATH;
--	else if(!resources.compare(0, STANDARD_PATH.length(), STANDARD_PATH))
--		resources = STANDARD_PATH + RESOURCE_PATH;
--#endif
--	// If the resources are not here, search in the directories containing this
--	// one. This allows, for example, a Mac app that does not actually have the
--	// resources embedded within it.
--	while(!Exists(resources + "credits.txt"))
--	{
--		size_t pos = resources.rfind('/', resources.length() - 2);
--		if(pos == string::npos || pos == 0)
--			throw runtime_error("Unable to find the resource directories!");
--		resources.erase(pos + 1);
--	}
-+
-+	resources = "%NIXPKGS_RESOURCES_PATH%";
-+
- 	dataPath = resources + "data/";
- 	imagePath = resources + "images/";
- 	soundPath = resources + "sounds/";
