From: "David Hummel" <6109326+hummeltech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apacheHttpdPackages.mod_tile: 0.7.1 -> 0.7.2
Date: Sat, 23 Nov 2024 09:20:29 +0000
Message-ID: <358361.patch.8085f295241a@nixpkgs.nixlore.dev>
In-Reply-To: <358361@nixpkgs.nixlore.dev>
References: <358361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358361/commits/8085f295241ac469b204da0db20f4efe9cc3746f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7530892b4ada154485962b6c376af6725c3ba638)
---
 .../http/apache-modules/mod_tile/default.nix  |  9 ++-----
 .../mod_tile/mod_tile-std_optional.patch      | 26 -------------------
 2 files changed, 2 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/servers/http/apache-modules/mod_tile/mod_tile-std_optional.patch

diff --git a/pkgs/servers/http/apache-modules/mod_tile/default.nix b/pkgs/servers/http/apache-modules/mod_tile/default.nix
index 6c64478cc125..1f86587c7d1c 100644
--- a/pkgs/servers/http/apache-modules/mod_tile/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_tile/default.nix
@@ -20,20 +20,15 @@
 
 stdenv.mkDerivation rec {
   pname = "mod_tile";
-  version = "0.7.1";
+  version = "0.7.2";
 
   src = fetchFromGitHub {
     owner = "openstreetmap";
     repo = "mod_tile";
     rev = "refs/tags/v${version}";
-    hash = "sha256-zXUwTG8cqAkY5MC1jAc2TtMgNMQPLc5nc22okVYP4ME=";
+    hash = "sha256-JC275LKsCeEo5DcIX0X7kcLoijQJqfJvBvw8xi2gwpk=";
   };
 
-  patches = [
-    # Support Mapnik >= v4.0.0-rc2 (boost:optional no longer used)
-    ./mod_tile-std_optional.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
diff --git a/pkgs/servers/http/apache-modules/mod_tile/mod_tile-std_optional.patch b/pkgs/servers/http/apache-modules/mod_tile/mod_tile-std_optional.patch
deleted file mode 100644
index 1f63ce0bc1f1..000000000000
--- a/pkgs/servers/http/apache-modules/mod_tile/mod_tile-std_optional.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index e68d2e9..ddba150 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -48,7 +48,7 @@ find_package(LIBMEMCACHED)
- find_package(LIBRADOS)
- 
- if(LIBMAPNIK_VERSION STRGREATER_EQUAL "4")
--  set(CMAKE_CXX_STANDARD 14)
-+  set(CMAKE_CXX_STANDARD 17)
- endif()
- 
- # Programs
-diff --git a/src/parameterize_style.cpp b/src/parameterize_style.cpp
-index 8db7122..7100735 100644
---- a/src/parameterize_style.cpp
-+++ b/src/parameterize_style.cpp
-@@ -72,7 +74,7 @@ static void parameterize_map_language(mapnik::Map &m, char * parameter)
- 		mapnik::parameters params = l.datasource()->params();
- 
- 		if (params.find("table") != params.end()) {
--			boost::optional<std::string> table = params.get<std::string>("table");
-+			auto table = params.get<std::string>("table");
- 
- 			if (table && table->find(",name") != std::string::npos) {
- 				std::string str = *table;
