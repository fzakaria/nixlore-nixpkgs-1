From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hybridreverb2: handle dbusSupport
Date: Thu, 30 Nov 2023 23:55:08 +0000
Message-ID: <271319.patch.766d95280829@nixpkgs.nixlore.dev>
In-Reply-To: <271319@nixpkgs.nixlore.dev>
References: <271319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271319/commits/766d95280829f752dabbe5dc6e18b0d4af381b01
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/hybridreverb2/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/hybridreverb2/default.nix b/pkgs/applications/audio/hybridreverb2/default.nix
index 8cd7cc50f748..8ae3809020af 100644
--- a/pkgs/applications/audio/hybridreverb2/default.nix
+++ b/pkgs/applications/audio/hybridreverb2/default.nix
@@ -14,8 +14,7 @@
 , libXdmcp
 , libxkbcommon
 , libepoxy
-, at-spi2-core
-, dbus
+, dbusSupport ? stdenv.hostPlatform.isLinux, at-spi2-core, dbus
 , curl
 , fftwFloat
 }:
@@ -59,8 +58,10 @@ stdenv.mkDerivation rec {
     libXdmcp
     libxkbcommon
     libepoxy
+  ] ++ lib.optionals dbusSupport [
     at-spi2-core
     dbus
+  ] ++ [
     curl
     fftwFloat
   ];
