From: "Bruno Bigras" <24027+bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] router: add updateScript and testVersion
Date: Sat, 24 Aug 2024 04:40:40 +0000
Message-ID: <336943.patch.113cefaddcbe@nixpkgs.nixlore.dev>
In-Reply-To: <336943@nixpkgs.nixlore.dev>
References: <336943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336943/commits/113cefaddcbe0f89393a48f8e43e31ba8b658939
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/router/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ro/router/package.nix b/pkgs/by-name/ro/router/package.nix
index 859456d6c7ab..6a7205b293b0 100644
--- a/pkgs/by-name/ro/router/package.nix
+++ b/pkgs/by-name/ro/router/package.nix
@@ -7,6 +7,9 @@
   pkg-config,
   protobuf,
   elfutils,
+  nix-update-script,
+  testers,
+  router,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -40,6 +43,11 @@ rustPlatform.buildRustPackage rec {
     "-- --skip=query_planner::tests::missing_typename_and_fragments_in_requires"
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion { package = router; };
+  };
+
   meta = with lib; {
     description = "Configurable, high-performance routing runtime for Apollo Federation";
     homepage = "https://www.apollographql.com/docs/router/";
