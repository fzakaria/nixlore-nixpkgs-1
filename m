From: "360ied" <19516527+360ied@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] checkpoint
Date: Wed, 13 Dec 2023 15:00:52 +0000
Message-ID: <273995.patch.a499ca9a08c8@nixpkgs.nixlore.dev>
In-Reply-To: <273995@nixpkgs.nixlore.dev>
References: <273995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273995/commits/a499ca9a08c8a8762030419fe1cbac4e38b8cba3
X-GitHub-Login: 360ied
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/endless-sky/default.nix  | 10 ++++++--
 pkgs/games/endless-sky/fixes.patch  | 23 -----------------
 pkgs/games/endless-sky/fixes2.patch | 40 +++++++++++++++++++++++++++++
 3 files changed, 48 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/games/endless-sky/fixes2.patch

diff --git a/pkgs/games/endless-sky/default.nix b/pkgs/games/endless-sky/default.nix
index ac44390faf56..1308e5e3a21b 100644
--- a/pkgs/games/endless-sky/default.nix
+++ b/pkgs/games/endless-sky/default.nix
@@ -4,19 +4,25 @@
 
 stdenv.mkDerivation rec {
   pname = "endless-sky";
-  version = "0.9.16.1";
+  version = "0.10.2";
 
   src = fetchFromGitHub {
     owner = "endless-sky";
     repo = "endless-sky";
     rev = "v${version}";
-    sha256 = "sha256-bohljxAtSVqsfnge6t4LF3pC1s1r99v3hNLKTBquC20=";
+    sha256 = "sha256-z53hFNuXiD5pwmpL7v8uttL+DvQpe5/hT2EE/WhP9FA=";
   };
 
   patches = [
     ./fixes.patch
+    ./fixes2.patch
   ];
 
+  postPatch = ''
+    substituteInPlace source/Files.cpp \
+      --replace '%NIXPKGS_RESOURCES_PATH%' "$out/share/games/endless-sky"
+  '';
+
   preBuild = ''
     export AR="${stdenv.cc.targetPrefix}gcc-ar"
   '';
diff --git a/pkgs/games/endless-sky/fixes.patch b/pkgs/games/endless-sky/fixes.patch
index 359e2ee4af3b..e6163ff6d900 100644
--- a/pkgs/games/endless-sky/fixes.patch
+++ b/pkgs/games/endless-sky/fixes.patch
@@ -11,26 +11,3 @@ index 48fd080..419b40d 100644
  
  # Install the desktop file:
  env.Install("$DESTDIR$PREFIX/share/applications", "endless-sky.desktop")
-diff --git a/source/Files.cpp b/source/Files.cpp
-index c8c8957..d196459 100644
---- a/source/Files.cpp
-+++ b/source/Files.cpp
-@@ -114,15 +114,9 @@ void Files::Init(const char * const *argv)
- 	if(resources.back() != '/')
- 		resources += '/';
- #if defined __linux__ || defined __FreeBSD__ || defined __DragonFly__
--	// Special case, for Linux: the resource files are not in the same place as
--	// the executable, but are under the same prefix (/usr or /usr/local).
--	static const string LOCAL_PATH = "/usr/local/";
--	static const string STANDARD_PATH = "/usr/";
--	static const string RESOURCE_PATH = "share/games/endless-sky/";
--	if(!resources.compare(0, LOCAL_PATH.length(), LOCAL_PATH))
--		resources = LOCAL_PATH + RESOURCE_PATH;
--	else if(!resources.compare(0, STANDARD_PATH.length(), STANDARD_PATH))
--		resources = STANDARD_PATH + RESOURCE_PATH;
-+	// Workaround for NixOS. Not sure how to proceed with other OSes, feedback
-+	// is welcome.
-+	resources += "../share/games/endless-sky/";
- #elif defined __APPLE__
- 	// Special case for Mac OS X: the resources are in ../Resources relative to
- 	// the folder the binary is in.
diff --git a/pkgs/games/endless-sky/fixes2.patch b/pkgs/games/endless-sky/fixes2.patch
new file mode 100644
index 000000000000..089e063d174c
--- /dev/null
+++ b/pkgs/games/endless-sky/fixes2.patch
@@ -0,0 +1,40 @@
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
