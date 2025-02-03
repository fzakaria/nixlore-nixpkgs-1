From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matomo: make src overridable
Date: Mon, 03 Feb 2025 10:43:18 +0000
Message-ID: <379069.patch.37d8d3a6987a@nixpkgs.nixlore.dev>
In-Reply-To: <379069@nixpkgs.nixlore.dev>
References: <379069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379069/commits/37d8d3a6987a0437da138bc14f2490510adbc101
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matomo/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matomo/package.nix b/pkgs/by-name/ma/matomo/package.nix
index 9b745dc559f8..7fa7a9648183 100644
--- a/pkgs/by-name/ma/matomo/package.nix
+++ b/pkgs/by-name/ma/matomo/package.nix
@@ -7,12 +7,14 @@
   nixosTests,
   nix-update-script,
 }:
-
+let
+  fetchurl' = lib.makeOverridable fetchurl;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "matomo";
   version = "5.2.2";
 
-  src = fetchurl {
+  src = fetchurl' {
     url = "https://builds.matomo.org/matomo-${finalAttrs.version}.tar.gz";
     hash = "sha256-ZEwz/KKZZwTFsKfwR0iKZM1ta4CUXJsWgBXika+pjb0=";
   };
