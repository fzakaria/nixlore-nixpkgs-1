From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] meterbridge: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 09:14:26 +0000
Message-ID: <601211.patch.ca7c671cb5e3@nixpkgs.nixlore.dev>
In-Reply-To: <601211@nixpkgs.nixlore.dev>
References: <601211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601211/commits/ca7c671cb5e3910c32976c93b9a53d7560eb9fe1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meterbridge/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/me/meterbridge/package.nix b/pkgs/by-name/me/meterbridge/package.nix
index ffcfeb7b142d..9682e5d10931 100644
--- a/pkgs/by-name/me/meterbridge/package.nix
+++ b/pkgs/by-name/me/meterbridge/package.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
     ./fix_build_with_gcc-5.patch
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libGL
@@ -31,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     libjack2
   ];
 
+  configureFlags = [ "SDL_CONFIG=${lib.getExe' (lib.getDev SDL) "sdl-config"}" ];
+
   meta = {
     description = "Various meters (VU, PPM, DPM, JF, SCO) for Jack Audio Connection Kit";
     homepage = "http://plugin.org.uk/meterbridge/";
