From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snis-unwrapped: use --replace-fail instead of --replace
Date: Wed, 12 Mar 2025 02:17:25 +0000
Message-ID: <389139.patch.e09e6671f9ab@nixpkgs.nixlore.dev>
In-Reply-To: <389139@nixpkgs.nixlore.dev>
References: <389139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389139/commits/e09e6671f9ab30536daea097dc5e778d42ef2cca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snis-unwrapped/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sn/snis-unwrapped/package.nix b/pkgs/by-name/sn/snis-unwrapped/package.nix
index 24bab16c2084..51ac65f3f8d2 100644
--- a/pkgs/by-name/sn/snis-unwrapped/package.nix
+++ b/pkgs/by-name/sn/snis-unwrapped/package.nix
@@ -40,14 +40,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace Makefile \
-      --replace "OPUSARCHIVE=libopus.a" "OPUSARCHIVE=" \
-      --replace "-I./opus-1.3.1/include" "-I${libopus.dev}/include/opus"
+      --replace-fail "OPUSARCHIVE=libopus.a" "OPUSARCHIVE=" \
+      --replace-fail "-I./opus-1.3.1/include" "-I${libopus.dev}/include/opus"
     substituteInPlace snis_text_to_speech.sh \
-      --replace "pico2wave" "${sox}/bin/pico2wave" \
-      --replace "espeak" "${espeak-classic}/bin/espeak" \
-      --replace "play" "${sox}/bin/play" \
-      --replace "aplay" "${alsa-utils}/bin/aplay" \
-      --replace "/bin/rm" "${coreutils}/bin/rm"
+      --replace-fail "pico2wave" "${sox}/bin/pico2wave" \
+      --replace-fail "espeak" "${espeak-classic}/bin/espeak" \
+      --replace-fail "aplay" "${alsa-utils}/bin/aplay" \
+      --replace-fail "play" "${sox}/bin/play" \
+      --replace-fail "/bin/rm" "${coreutils}/bin/rm"
   '';
 
   nativeBuildInputs = [
