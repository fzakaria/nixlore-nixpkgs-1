From: "Loymdayddaud" <145969603+TheGiraffe3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Update endless-sky patch
Date: Sat, 08 Mar 2025 12:04:57 +0000
Message-ID: <388189.patch.46c067e3bb88@nixpkgs.nixlore.dev>
In-Reply-To: <388189@nixpkgs.nixlore.dev>
References: <388189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388189/commits/46c067e3bb8843ef3221c25671519b767eb22a30
X-GitHub-Login: TheGiraffe3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks FliegendeWurst for the help with this!

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/en/endless-sky/fixes.patch | 60 ++++---------------------
 1 file changed, 8 insertions(+), 52 deletions(-)

diff --git a/pkgs/by-name/en/endless-sky/fixes.patch b/pkgs/by-name/en/endless-sky/fixes.patch
index 63fc4c168557..2983ab5e66e9 100644
--- a/pkgs/by-name/en/endless-sky/fixes.patch
+++ b/pkgs/by-name/en/endless-sky/fixes.patch
@@ -12,58 +12,14 @@ index 48fd080..419b40d 100644
  # Install the desktop file:
  env.Install("$DESTDIR$PREFIX/share/applications", "endless-sky.desktop")
 diff --git a/source/Files.cpp b/source/Files.cpp
-index 8e550d0dd..bb7dd1281 100644
+index f5dec21..ad57c55 100644
 --- a/source/Files.cpp
 +++ b/source/Files.cpp
-@@ -84,49 +84,8 @@ void Files::Init(const char * const *argv)
- 
+@@ -115,6 +115,7 @@ void Files::Init(const char * const *argv)
+ 		else if(IsParent(STANDARD_PATH, resources))
+ 			resources = STANDARD_PATH / RESOURCE_PATH;
+ #endif
++		resources = "%NIXPKGS_RESOURCES_PATH%";
  	}
- 
--	if(resources.empty())
--	{
--		// Find the path to the resource directory. This will depend on the
--		// operating system, and can be overridden by a command line argument.
--		char *basePath = SDL_GetBasePath();
--		if(!basePath)
--			throw runtime_error("Unable to get path to resource directory!");
--		resources = basePath;
--		SDL_free(basePath);
--
--		if(Exists(resources))
--			resources = filesystem::canonical(resources);
--
--#if defined __linux__ || defined __FreeBSD__ || defined __DragonFly__
--		// Special case, for Linux: the resource files are not in the same place as
--		// the executable, but are under the same prefix (/usr or /usr/local).
--		// When used as an iterator, a trailing / will create an empty item at
--		// the end, so parent paths do not include it.
--		static const filesystem::path LOCAL_PATH = "/usr/local";
--		static const filesystem::path STANDARD_PATH = "/usr";
--		static const filesystem::path RESOURCE_PATH = "share/games/endless-sky/";
--
--		const auto IsParent = [](const auto parent, const auto child) -> bool {
--			if(distance(child.begin(), child.end()) < distance(parent.begin(), parent.end()))
--				return false;
--			return equal(parent.begin(), parent.end(), child.begin());
--		};
--
--		if(IsParent(LOCAL_PATH, resources))
--			resources = LOCAL_PATH / RESOURCE_PATH;
--		else if(IsParent(STANDARD_PATH, resources))
--			resources = STANDARD_PATH / RESOURCE_PATH;
--#endif
--	}
--	// If the resources are not here, search in the directories containing this
--	// one. This allows, for example, a Mac app that does not actually have the
--	// resources embedded within it.
--	while(!Exists(resources / "credits.txt"))
--	{
--		if(!resources.has_parent_path() || resources.parent_path() == resources)
--			throw runtime_error("Unable to find the resource directories!");
--		resources = resources.parent_path();
--	}
-+	resources = "%NIXPKGS_RESOURCES_PATH%";
-+
- 	dataPath = resources / "data/";
- 	imagePath = resources / "images/";
- 	soundPath = resources / "sounds/";
+ 	// If the resources are not here, search in the directories containing this
+ 	// one. This allows, for example, a Mac app that does not actually have the
