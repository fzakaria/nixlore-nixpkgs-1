From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uwc: drop
Date: Thu, 26 Sep 2024 17:41:40 +0000
Message-ID: <344698.patch.ac769c6673d5@nixpkgs.nixlore.dev>
In-Reply-To: <344698@nixpkgs.nixlore.dev>
References: <344698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344698/commits/ac769c6673d5db2dbf19aaef706594275a9b55ee
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/uwc/default.nix | 25 -------------------------
 pkgs/top-level/aliases.nix      |  1 +
 pkgs/top-level/all-packages.nix |  2 --
 3 files changed, 1 insertion(+), 27 deletions(-)
 delete mode 100644 pkgs/tools/text/uwc/default.nix

diff --git a/pkgs/tools/text/uwc/default.nix b/pkgs/tools/text/uwc/default.nix
deleted file mode 100644
index 42777accb826..000000000000
--- a/pkgs/tools/text/uwc/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ rustPlatform, lib, fetchFromGitLab }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "uwc";
-  version = "1.0.5";
-
-  src = fetchFromGitLab {
-    owner = "dead10ck";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-x2mijB1GkxdraFroG1+PiBzWKPjsaAeoDt0HFL2v93I=";
-  };
-
-  cargoHash = "sha256-0IvOaQaXfdEz5tlXh5gTbnZG9QZSWDVHGOqYq8aWOIc=";
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "Like wc, but unicode-aware, and with per-line mode";
-    mainProgram = "uwc";
-    homepage = "https://gitlab.com/dead10ck/uwc";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ShamrockLee ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 17682f14430c..50e32a1f44d5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1613,6 +1613,7 @@ mapAliases {
   utahfs = throw "utahfs has been removed, as it is broken and lack of maintenance from upstream"; # Added 2023-09-29
   util-linuxCurses = util-linux; # Added 2022-04-12
   utillinux = util-linux; # Added 2020-11-24
+  uwc = throw "uwc has been removed, as it is broken and lack of maintenance from upstream"; # Added 2024-09-27
 
   ### V ###
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 36909331c849..34d8b67c73bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13404,8 +13404,6 @@ with pkgs;
 
   usync = callPackage ../applications/misc/usync { };
 
-  uwc = callPackage ../tools/text/uwc { };
-
   uwsgi = callPackage ../servers/uwsgi { };
 
   uwufetch = callPackage ../tools/misc/uwufetch { };
