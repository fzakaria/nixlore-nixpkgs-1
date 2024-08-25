From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qownnotes: 24.8.5 -> 24.8.6
Date: Sun, 25 Aug 2024 00:31:13 +0000
Message-ID: <336920.c2308589922@nixpkgs.nixlore.dev>
In-Reply-To: <336920@nixpkgs.nixlore.dev>
References: <336920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336920#issuecomment-2308589922
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting the variables works.
```diff
--- a/src/cmake/FindBotan2.cmake
+++ b/src/cmake/FindBotan2.cmake
@@ -40,9 +40,9 @@ if(Botan2_FOUND)
             UNKNOWN IMPORTED GLOBAL
         )
         set_target_properties(Botan2::Botan2 PROPERTIES
-            INTERFACE_INCLUDE_DIRECTORIES ${Botan2_INCLUDE_DIRS}
-            IMPORTED_LOCATION ${Botan2_FullLibraryPath}
-            LINK_FLAGS ${Botan2_LDFLAGS_OTHER}
+            INTERFACE_INCLUDE_DIRECTORIES "${Botan2_INCLUDE_DIRS}"
+            IMPORTED_LOCATION "${Botan2_FullLibraryPath}"
+            LINK_FLAGS "${Botan2_LDFLAGS_OTHER}"
         )
     endif()
 endif()
```
