From: =?utf-8?q?Jakob_Sch=C3=B6ttl?= <jschoett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lychee: 0.18.1 -> 0.19.1
Date: Thu, 10 Jul 2025 08:34:17 +0000
Message-ID: <423986.patch.bc122c4fab1e@nixpkgs.nixlore.dev>
In-Reply-To: <423986@nixpkgs.nixlore.dev>
References: <423986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423986/commits/bc122c4fab1e3540e6f878e1bfe63c2d339d116e
X-GitHub-Login: schoettl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lychee/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ly/lychee/package.nix b/pkgs/by-name/ly/lychee/package.nix
index 50d841d2a8a0..2b104cabac9e 100644
--- a/pkgs/by-name/ly/lychee/package.nix
+++ b/pkgs/by-name/ly/lychee/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "lychee";
-  version = "0.18.1";
+  version = "0.19.1";
 
   src = fetchFromGitHub {
     owner = "lycheeverse";
     repo = pname;
     rev = "lychee-v${version}";
-    hash = "sha256-aT7kVN2KM90M193h4Xng6+v69roW0J4GLd+29BzALhI=";
+    hash = "sha256-OyJ3K6ZLAUCvvrsuhN3FMh31sAYe1bWPmOSibdBL9+4=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-TKKhT4AhV2uzXOHRnKHiZJusNoCWUliKmKvDw+Aeqnc=";
+  cargoHash = "sha256-hruCTnj6rZak5JbZjtdSpajg+Y+GVTZqvS0Z09S7cfE=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -38,6 +38,7 @@ rustPlatform.buildRustPackage rec {
     # "error reading DNS system conf: No such file or directory (os error 2)" } }
     "--skip=archive::wayback::tests::wayback_suggestion"
     "--skip=archive::wayback::tests::wayback_suggestion_unknown_url"
+    "--skip=archive::wayback::tests::wayback_api_no_breaking_changes"
     "--skip=cli::test_dont_dump_data_uris_by_default"
     "--skip=cli::test_dump_data_uris_in_verbose_mode"
     "--skip=cli::test_exclude_example_domains"
