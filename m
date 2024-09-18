From: "Erlend Hamberg" <erlend@hamberg.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang-ls: 0.52.0 -> 0.53.0
Date: Wed, 18 Sep 2024 16:53:35 +0000
Message-ID: <342843.patch.19998d5b8b5f@nixpkgs.nixlore.dev>
In-Reply-To: <342843@nixpkgs.nixlore.dev>
References: <342843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342843/commits/19998d5b8b5f030b723e904aea6d689f65d126fc
X-GitHub-Login: ehamberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../beam-modules/erlang-ls/default.nix        |  4 +--
 .../beam-modules/erlang-ls/rebar-deps.nix     | 34 +++++++++----------
 2 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/beam-modules/erlang-ls/default.nix b/pkgs/development/beam-modules/erlang-ls/default.nix
index a2ea7c8bd449..09a50b4e95c7 100644
--- a/pkgs/development/beam-modules/erlang-ls/default.nix
+++ b/pkgs/development/beam-modules/erlang-ls/default.nix
@@ -1,7 +1,7 @@
 { fetchFromGitHub, fetchgit, fetchHex, rebar3Relx, buildRebar3, rebar3-proper
 , stdenv, writeScript, lib }:
 let
-  version = "0.52.0";
+  version = "0.53.0";
   owner = "erlang-ls";
   repo = "erlang_ls";
   deps = import ./rebar-deps.nix {
@@ -24,7 +24,7 @@ rebar3Relx {
   inherit version;
   src = fetchFromGitHub {
     inherit owner repo;
-    hash = "sha256-tV7M8y0R+BN5ATxM03K0/gtHgITI9KxtvA7o0ft8RuE=";
+    hash = "sha256-BJd2Ej3Wb6KuYO5x5YcKL6qjGt/zyHl7QqP0mgKf9Fk=";
     rev = version;
   };
   releaseType = "escript";
diff --git a/pkgs/development/beam-modules/erlang-ls/rebar-deps.nix b/pkgs/development/beam-modules/erlang-ls/rebar-deps.nix
index 6a6ef5b3747c..3a2c7dda9110 100644
--- a/pkgs/development/beam-modules/erlang-ls/rebar-deps.nix
+++ b/pkgs/development/beam-modules/erlang-ls/rebar-deps.nix
@@ -26,11 +26,11 @@ let
     };
     quickrand = builder {
       name = "quickrand";
-      version = "2.0.1";
+      version = "2.0.7";
       src = fetchHex {
         pkg = "quickrand";
-        version = "2.0.1";
-        sha256 = "sha256-FNtn1K72uIFYEOyfPM714yS3O1bK42h/mddSuFvdTJY=";
+        version = "2.0.7";
+        sha256 = "sha256-uKy/iaIkvCF8MHDKi+vG6yNtvn+XZ5k7J0CE6gRNNfA=";
       };
       beamDeps = [ ];
     };
@@ -46,11 +46,11 @@ let
     };
     katana_code = builder {
       name = "katana_code";
-      version = "0.2.1";
+      version = "2.1.1";
       src = fetchHex {
         pkg = "katana_code";
-        version = "0.2.1";
-        sha256 = "sha256-hEitP1bZgU+YoovmUPcZG91QZXXjRcwW1YZmCxD26ZI=";
+        version = "2.1.1";
+        sha256 = "sha256-BoDzNSW5qILm9NMCJRixXEb2SL17Db6GkAmA/hwpFAQ=";
       };
       beamDeps = [ ];
     };
@@ -116,12 +116,12 @@ let
       beamDeps = [ katana_code ];
     };
     jsx = builder {
-      name = "jsx";
-      version = "3.0.0";
+      name = "json_polyfill";
+      version = "0.1.4";
       src = fetchHex {
-        pkg = "jsx";
-        version = "3.0.0";
-        sha256 = "sha256-N77KBDX1yoovRfdqRiEedkGPvvgMNvA2HCSfx1BZ3G0=";
+        pkg = "json_polyfill";
+        version = "0.1.4";
+        sha256 = "sha256-SMOX7iVH+kWe3gGjDsDoVxer7TAQhnpj7qrF8gMnQwM=";
       };
       beamDeps = [ ];
     };
@@ -138,11 +138,11 @@ let
     };
     erlfmt = builder {
       name = "erlfmt";
-      version = "1.3.0";
+      version = "1.5.0";
       src = fetchHex {
         pkg = "erlfmt";
-        version = "1.3.0";
-        sha256 = "sha256-KoSqHrovT8190x1cV+neK8JwXdoY2kVT8n33EUz6oFI=";
+        version = "1.5.0";
+        sha256 = "sha256-OTOkDPvnkK2U5bZQs2iB3nBFYxkmPBR5tVbpr9vYDHU=";
       };
       beamDeps = [ ];
     };
@@ -158,11 +158,11 @@ let
     };
     elvis_core = builder {
       name = "elvis_core";
-      version = "1.3.1";
+      version = "3.2.5";
       src = fetchHex {
         pkg = "elvis_core";
-        version = "1.3.1";
-        sha256 = "sha256-eoiQv4GFoyUs1OvYJv5fita5MCTt+IV26yeunl3BnWk=";
+        version = "3.2.5";
+        sha256 = "sha256-NNkhjwuAclEZA79sy/WesXZd7Pxz/MaDO6XIlZ2384M=";
       };
       beamDeps = [ katana_code zipper ];
     };
