From: "Loymdayddaud" <145969603+TheGiraffe3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Update endless-sky patch
Date: Sat, 08 Mar 2025 12:04:56 +0000
Message-ID: <388189.patch.b33b412378a7@nixpkgs.nixlore.dev>
In-Reply-To: <388189@nixpkgs.nixlore.dev>
References: <388189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388189/commits/b33b412378a7f95411b05b91a6f65a4b8bcef0e7
X-GitHub-Login: TheGiraffe3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/endless-sky/fixes.patch | 29 ++++++++++++++++++-------
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/en/endless-sky/fixes.patch b/pkgs/by-name/en/endless-sky/fixes.patch
index e01b1102b49e..63fc4c168557 100644
--- a/pkgs/by-name/en/endless-sky/fixes.patch
+++ b/pkgs/by-name/en/endless-sky/fixes.patch
@@ -12,13 +12,26 @@ index 48fd080..419b40d 100644
  # Install the desktop file:
  env.Install("$DESTDIR$PREFIX/share/applications", "endless-sky.desktop")
 diff --git a/source/Files.cpp b/source/Files.cpp
-index de27023e..4225051f 100644
+index 8e550d0dd..bb7dd1281 100644
 --- a/source/Files.cpp
 +++ b/source/Files.cpp
-@@ -108,32 +108,9 @@ void Files::Init(const char * const *argv)
- 		resources = str;
- 		SDL_free(str);
+@@ -84,49 +84,8 @@ void Files::Init(const char * const *argv)
+ 
  	}
+ 
+-	if(resources.empty())
+-	{
+-		// Find the path to the resource directory. This will depend on the
+-		// operating system, and can be overridden by a command line argument.
+-		char *basePath = SDL_GetBasePath();
+-		if(!basePath)
+-			throw runtime_error("Unable to get path to resource directory!");
+-		resources = basePath;
+-		SDL_free(basePath);
+-
+-		if(Exists(resources))
+-			resources = filesystem::canonical(resources);
+-
 -#if defined __linux__ || defined __FreeBSD__ || defined __DragonFly__
 -		// Special case, for Linux: the resource files are not in the same place as
 -		// the executable, but are under the same prefix (/usr or /usr/local).
@@ -48,9 +61,9 @@ index de27023e..4225051f 100644
 -		if(!resources.has_parent_path() || resources.parent_path() == resources)
 -			throw runtime_error("Unable to find the resource directories!");
 -		resources = resources.parent_path();
-+
+-	}
 +	resources = "%NIXPKGS_RESOURCES_PATH%";
 +
- 	dataPath = resources + "data/";
- 	imagePath = resources + "images/";
- 	soundPath = resources + "sounds/";
+ 	dataPath = resources / "data/";
+ 	imagePath = resources / "images/";
+ 	soundPath = resources / "sounds/";
