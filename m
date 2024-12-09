From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] titanium-alloy: remove
Date: Mon, 09 Dec 2024 22:49:43 +0000
Message-ID: <363755.patch.9c1722087620@nixpkgs.nixlore.dev>
In-Reply-To: <363755@nixpkgs.nixlore.dev>
References: <363755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363755/commits/9c17220876206ca794be6d37a06a6dac1f3d0d57
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/titanium-alloy/package.nix | 29 ----------------------
 pkgs/development/node-packages/aliases.nix |  1 -
 2 files changed, 30 deletions(-)
 delete mode 100644 pkgs/by-name/ti/titanium-alloy/package.nix

diff --git a/pkgs/by-name/ti/titanium-alloy/package.nix b/pkgs/by-name/ti/titanium-alloy/package.nix
deleted file mode 100644
index e0e534db5d53..000000000000
--- a/pkgs/by-name/ti/titanium-alloy/package.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib
-, buildNpmPackage
-, fetchFromGitHub
-}:
-
-buildNpmPackage rec {
-  pname = "alloy";
-  version = "2.0.2";
-
-  src = fetchFromGitHub {
-    owner = "tidev";
-    repo = "alloy";
-    rev = version;
-    hash = "sha256-s1hAbbUy7k/GacBIk8OMD48/1IUcRcpV3LnrCCZim1A=";
-  };
-
-  npmDepsHash = "sha256-YNyFrO6+oFluyk3TlUf/0vdHrgTJ3l5DN801wnpBa6s=";
-
-  dontNpmBuild = true;
-
-  meta = {
-    changelog = "https://github.com/tidev/alloy/blob/${src.rev}/CHANGELOG.md";
-    description = "MVC framework for the Appcelerator Titanium SDK";
-    homepage = "https://github.com/tidev/alloy";
-    license = lib.licenses.asl20;
-    mainProgram = "alloy";
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 6a1059896ef7..270385e8c405 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -53,7 +53,6 @@ mapAliases {
   "@vue/language-server" = pkgs.vue-language-server; # added 2024-06-15
   "@withgraphite/graphite-cli" = pkgs.graphite-cli; # added 2024-01-25
   "@zwave-js/server" = pkgs.zwave-js-server; # Added 2023-09-09
-  alloy = pkgs.titanium-alloy; # added 2023-08-17
   antennas = pkgs.antennas; # added 2023-07-30
   inherit (pkgs) autoprefixer; # added 2024-06-25
   inherit (pkgs) asar; # added 2023-08-26
