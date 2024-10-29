From: "Wesley Jr." <dev@wesleyjrz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polybar-pulseaudio-control: add missing runtime dependencies
Date: Tue, 29 Oct 2024 02:09:12 +0000
Message-ID: <352006.patch.fd292fff0676@nixpkgs.nixlore.dev>
In-Reply-To: <352006@nixpkgs.nixlore.dev>
References: <352006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352006/commits/fd292fff0676f02ed56bcc74139d138124e878d2
X-GitHub-Login: wesleyjrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polybar-pulseaudio-control/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/polybar-pulseaudio-control/package.nix b/pkgs/by-name/po/polybar-pulseaudio-control/package.nix
index a4063dd34f8c..44067422bf1f 100644
--- a/pkgs/by-name/po/polybar-pulseaudio-control/package.nix
+++ b/pkgs/by-name/po/polybar-pulseaudio-control/package.nix
@@ -2,6 +2,8 @@
 , bash
 , coreutils
 , fetchFromGitHub
+, gnused
+, gnugrep
 , gawk
 , makeWrapper
 , pulseaudio
@@ -28,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     install -Dm755 pulseaudio-control.bash $out/bin/pulseaudio-control
     wrapProgram "$out/bin/pulseaudio-control" \
-      --prefix PATH : "${lib.makeBinPath [ bash coreutils gawk pulseaudio ]}"
+      --prefix PATH : "${lib.makeBinPath [ bash coreutils gnused gnugrep gawk pulseaudio ]}"
 
     runHook postInstall
   '';
@@ -39,6 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/marioortizmanero/polybar-pulseaudio-control";
     platforms = platforms.linux;
     license = licenses.mit;
-    maintainers = with maintainers; [ benlemasurier ];
+    maintainers = with maintainers; [ benlemasurier wesleyjrz ];
   };
 })
