From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re-isearch: unstable-2022-03-24 -> 2.20220925.4.0a-unstable-2025-03-16
Date: Fri, 04 Apr 2025 16:37:23 +0000
Message-ID: <393952.rc2029127824@nixpkgs.nixlore.dev>
In-Reply-To: <393952.patch.1f66861968c4@nixpkgs.nixlore.dev>
References: <393952@nixpkgs.nixlore.dev> <393952.patch.1f66861968c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393952#discussion_r2029127824
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/re-isearch/package.nix b/pkgs/by-name/re/re-isearch/package.nix
> @@ -7,15 +7,15 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "re-Isearch";
>      repo = "re-Isearch";
> -    rev = "e5953ea6c84285283be3689df7065908369cdbaf";
> -    sha256 = "sha256-D0PDqlWzIOHqdS2MlNzR2T5cyhiLcFlf30v6eFokoRQ=";
> +    rev = "56e0dfbe7468881b3958ca8e630f41a5354e9873";
> +    sha256 = "sha256-tI75D02/sFEkHDQX/BpDlu24WNP6Qh9G0MIfEvs8npM=";
>    };

Include the following patch (thanks @OPNA2608 for the help on this):
```nix
  patches = [ ./0001-fix-JsonHitTable-undefined-reference.patch ];
```
With the file `0001-fix-JsonHitTable-undefined-reference.patch` being:
```diff
# fixes "undefined reference to `IDB::JsonHitTable(RESULT const&)" build failure

---
 src/idb.cxx | 26 --------------------------
 1 file changed, 26 deletions(-)

diff --git a/src/idb.cxx b/src/idb.cxx
index 2469c06..753a9fb 100644
--- a/src/idb.cxx
+++ b/src/idb.cxx
@@ -5486,37 +5486,11 @@ STRING IDB::XMLHitTable(const RESULT& Result)
 }
 #endif

-#if 0
 STRING IDB::JsonHitTable(const RESULT& Result)
 {
-#if 1
   message_log (LOG_FATAL, "JsonHitTable is not yet implemented");
   return NulString;
-#else
-/*
-<folders>
-    <folder id="123" private="0" archived="0" order="1">Shopping</folder>
-</folders>
-
-is JSON
-
-{
-    "folders": {
-        "folder":{
-        "@": {
-            "id": "123",
-            "private": "0",
-            "archived": "0",
-            "order": "1"
-            },
-        "#": "Shopping"
-        }
-    }
-}
-*/
 }
-#endif
-#endif


 PIRSET IDB::SearchSmart(QUERY *Query, const STRING& DefaultField)
--
2.47.2
```
