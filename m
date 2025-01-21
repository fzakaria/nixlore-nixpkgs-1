From: "Pavel Sobolev" <contact@paveloom.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libui: use `g_strcasecmp` instead of `strcasecmp`
Date: Tue, 21 Jan 2025 16:37:19 +0000
Message-ID: <375584.patch.e41ded712f0a@nixpkgs.nixlore.dev>
In-Reply-To: <375584@nixpkgs.nixlore.dev>
References: <375584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375584/commits/e41ded712f0a0b2a885e2fd07defd2643fded446
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libui/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/libui/default.nix b/pkgs/development/libraries/libui/default.nix
index c3726929f9df..46be24a05630 100644
--- a/pkgs/development/libraries/libui/default.nix
+++ b/pkgs/development/libraries/libui/default.nix
@@ -30,6 +30,11 @@ stdenv.mkDerivation rec {
     lib.optional stdenv.hostPlatform.isLinux gtk3
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ Cocoa ];
 
+  postPatch = ''
+    substituteInPlace darwin/text.m unix/text.c \
+      --replace-fail "strcasecmp" "g_strcasecmp"
+  '';
+
   preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
     sed -i 's/set(CMAKE_OSX_DEPLOYMENT_TARGET "10.8")//' ./CMakeLists.txt
   '';
