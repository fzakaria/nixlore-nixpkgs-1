From: "Heinz Deinhart" <heinz@nix.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove libcurl workaround patch
Date: Sun, 05 May 2024 19:50:38 +0000
Message-ID: <309360.patch.3ee370f8c64e@nixpkgs.nixlore.dev>
In-Reply-To: <309360@nixpkgs.nixlore.dev>
References: <309360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309360/commits/3ee370f8c64e438f1d3c5b5811f519ab94ac819c
X-GitHub-Login: atemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ddnet-18.2-nixos-libcurl-brotli-disable.patch   | 13 -------------
 pkgs/games/ddnet/default.nix                        |  4 ----
 2 files changed, 17 deletions(-)
 delete mode 100644 pkgs/games/ddnet/ddnet-18.2-nixos-libcurl-brotli-disable.patch

diff --git a/pkgs/games/ddnet/ddnet-18.2-nixos-libcurl-brotli-disable.patch b/pkgs/games/ddnet/ddnet-18.2-nixos-libcurl-brotli-disable.patch
deleted file mode 100644
index 577cfa3811e1..000000000000
--- a/pkgs/games/ddnet/ddnet-18.2-nixos-libcurl-brotli-disable.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff -ur ddnet-18.2/src/engine/shared/http.cpp ddnet-18.2-nixos-libcurl-workaround/src/engine/shared/http.cpp
---- ddnet-18.2/src/engine/shared/http.cpp	2024-04-30 20:27:51.000000000 +0200
-+++ ddnet-18.2-nixos-libcurl-workaround/src/engine/shared/http.cpp	2024-05-05 21:17:33.792870233 +0200
-@@ -146,7 +146,8 @@
- 	curl_easy_setopt(pH, CURLOPT_URL, m_aUrl);
- 	curl_easy_setopt(pH, CURLOPT_NOSIGNAL, 1L);
- 	curl_easy_setopt(pH, CURLOPT_USERAGENT, GAME_NAME " " GAME_RELEASE_VERSION " (" CONF_PLATFORM_STRING "; " CONF_ARCH_STRING ")");
--	curl_easy_setopt(pH, CURLOPT_ACCEPT_ENCODING, ""); // Use any compression algorithm supported by libcurl.
-+	// curl_easy_setopt(pH, CURLOPT_ACCEPT_ENCODING, ""); // Use any compression algorithm supported by libcurl.
-+	curl_easy_setopt(pH, CURLOPT_ACCEPT_ENCODING, "gzip, deflate"); // NixOS libcurl workaround: don't use brotli
- 
- 	curl_easy_setopt(pH, CURLOPT_HEADERDATA, this);
- 	curl_easy_setopt(pH, CURLOPT_HEADERFUNCTION, HeaderCallback);
diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
index 6908f1f57a41..87ce27e96bff 100644
--- a/pkgs/games/ddnet/default.nix
+++ b/pkgs/games/ddnet/default.nix
@@ -50,10 +50,6 @@ stdenv.mkDerivation rec {
     hash = "sha256-cAz98SspJ5QFjw7rXtdmfShllAx89pg+PUs20bkmBCg=";
   };
 
-  patches = [
-    ./ddnet-18.2-nixos-libcurl-brotli-disable.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     ninja
