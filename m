From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arcan: disable tracy by default
Date: Mon, 30 Jun 2025 13:33:16 +0000
Message-ID: <421250.patch.b586af0af73c@nixpkgs.nixlore.dev>
In-Reply-To: <421250@nixpkgs.nixlore.dev>
References: <421250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421250/commits/b586af0af73cac5a210b19cb8aa7ce9a394e01ef
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the official build, tracy should be disabled by default:
https://chiselapp.com/user/letoram/repository/arcan/file?ci=tip&name=src/CMakeLists.txt&ln=184-195

Closes #421103
---
 pkgs/by-name/ar/arcan/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arcan/package.nix b/pkgs/by-name/ar/arcan/package.nix
index 47f6f512dd8a..acff817af09b 100644
--- a/pkgs/by-name/ar/arcan/package.nix
+++ b/pkgs/by-name/ar/arcan/package.nix
@@ -53,7 +53,8 @@
   useStaticLibuvc ? true,
   useStaticOpenAL ? true,
   useStaticSqlite ? true,
-  useTracy ? true,
+  # For debugging only, disabled by upstream
+  useTracy ? false,
   # Configurable options
   sources ? callPackage ./sources.nix { },
 }:
