From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonlander: drop
Date: Tue, 28 Nov 2023 00:34:26 +0000
Message-ID: <270527.patch.b5fe44dccaa4@nixpkgs.nixlore.dev>
In-Reply-To: <270527@nixpkgs.nixlore.dev>
References: <270527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270527/commits/b5fe44dccaa4983273d2741b15151f3536e9e07f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit da55691ab7e0189da1eeb3184beb679aaac1e40a)
---
 .../browsers/moonlander/default.nix           | 44 -------------------
 pkgs/top-level/aliases.nix                    |  2 +-
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/moonlander/default.nix

diff --git a/pkgs/applications/networking/browsers/moonlander/default.nix b/pkgs/applications/networking/browsers/moonlander/default.nix
deleted file mode 100644
index 94bbbadecc91..000000000000
--- a/pkgs/applications/networking/browsers/moonlander/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib
-, stdenv
-, fetchFromSourcehut
-, rustPlatform
-, atk
-, cairo
-, gdk-pixbuf
-, glib
-, gtk3
-, pango
-, pkg-config
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "moonlander";
-  version = "unstable-2021-05-23";
-
-  src = fetchFromSourcehut {
-    owner = "~admicos";
-    repo = "moonlander";
-    rev = "abfb9cd421092b73609a32d0a04d110294a48f5e";
-    hash = "sha256-kpaJRZPPVj8QTFfOx7nq3wN2jmyYASou7cgf+XY2RVU=";
-  };
-
-  cargoHash = "sha256-DL/EtZomrZlOFjUgNm6qnrB1MpXApkYKGubi+dB8aho=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    atk
-    cairo
-    gdk-pixbuf
-    glib
-    gtk3
-    pango
-  ];
-
-  meta = with lib; {
-    description = "Just another \"fancy\" Gemini client";
-    homepage = "https://sr.ht/~admicos/moonlander/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ azahi ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index df1ee47a4f2f..862bd64b2345 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -588,7 +588,7 @@ mapAliases ({
   monero = monero-cli; # Added 2021-11-28
   mongodb-4_0 = throw "mongodb-4_0 has been removed, it's end of life since April 2022"; # Added 2023-01-05
   mongodb-4_2 = throw "mongodb-4_2 has been removed, it's end of life since April 2023"; # Added 2023-06-06
-
+  moonlander = throw "'moonlander' has been removed due to it being broken and unmaintained"; # Added 2023-11-26
   moz-phab = mozphab; # Added 2022-08-09
   mozart-binary = throw "'mozart-binary' has been renamed to/replaced by 'mozart2-binary'"; # Converted to throw 2023-09-10
   mozart = throw "'mozart' has been renamed to/replaced by 'mozart2-binary'"; # Converted to throw 2023-09-10
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9a00d77dc74..58907896767b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33791,8 +33791,6 @@ with pkgs;
 
   moolticute = libsForQt5.callPackage ../applications/misc/moolticute { };
 
-  moonlander = callPackage ../applications/networking/browsers/moonlander { };
-
   moonlight-embedded = callPackage ../applications/misc/moonlight-embedded { };
 
   moonlight-qt = libsForQt5.callPackage ../applications/misc/moonlight-qt {
