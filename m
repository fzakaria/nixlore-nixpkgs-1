From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] firefoxpwa: fix libEGL detection
Date: Wed, 17 Apr 2024 13:16:17 +0000
Message-ID: <304785.patch.404bb210268b@nixpkgs.nixlore.dev>
In-Reply-To: <304785@nixpkgs.nixlore.dev>
References: <304785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304785/commits/404bb210268b33f5d1bfc34e1b25e146a3789529
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefoxpwa/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fi/firefoxpwa/package.nix b/pkgs/by-name/fi/firefoxpwa/package.nix
index d5aa674016d1..b75d6694c19d 100644
--- a/pkgs/by-name/fi/firefoxpwa/package.nix
+++ b/pkgs/by-name/fi/firefoxpwa/package.nix
@@ -10,6 +10,7 @@
   cups,
   firefox-unwrapped,
   libcanberra-gtk3,
+  libglvnd,
   libnotify,
   libva,
   mesa,
@@ -67,6 +68,7 @@ rustPlatform.buildRustPackage rec {
       libs =
         lib.optionals stdenv.isLinux [
           cups
+          libglvnd
           libnotify
           libva
           mesa
