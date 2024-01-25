From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emilua: refactor
Date: Thu, 25 Jan 2024 17:24:07 +0000
Message-ID: <283805.patch.fa96c0808ad3@nixpkgs.nixlore.dev>
In-Reply-To: <283805@nixpkgs.nixlore.dev>
References: <283805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283805/commits/fa96c0808ad3c455eba222da40118dd76c9160ce
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/emilua/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index c44621d661b1..d9ecedd47f5a 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -20,6 +20,7 @@
 , cereal
 , cmake
 , asciidoctor
+, makeWrapper
 }:
 
 let
@@ -64,6 +65,7 @@ stdenv.mkDerivation rec {
     meson
     cmake
     ninja
+    makeWrapper
   ];
 
   dontUseCmakeConfigure = true;
@@ -90,7 +92,12 @@ stdenv.mkDerivation rec {
     cp "packagefiles/trial.protocol/meson.build" "trial-protocol/"
     popd
 
-    substituteInPlace src/emilua_gperf.awk  --replace '#!/usr/bin/env -S gawk --file' '#!${gawk}/bin/gawk -f'
+    substituteInPlace src/emilua_gperf.awk  --replace '#!/usr/bin/env -S gawk --file' '#!${lib.getExe gawk} -f'
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/emilua \
+      --run 'export EMILUA_PATH=$EMILUA_PATH''${EMILUA_PATH:+:}$(unset _tmp; for profile in $NIX_PROFILES; do _tmp="$profile/lib/emilua-${(with lib; concatStringsSep "." (take 2 (splitVersion version)))}''${_tmp:+:}$_tmp"; done; printf '%s' "$_tmp")'
   '';
 
   meta = with lib; {
