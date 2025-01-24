From: "Robin" <boehnrobin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] format according to nixfmt
Date: Fri, 24 Jan 2025 01:11:10 +0000
Message-ID: <376274.patch.0b9d69d8b336@nixpkgs.nixlore.dev>
In-Reply-To: <376274@nixpkgs.nixlore.dev>
References: <376274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376274/commits/0b9d69d8b336fccff65c94609c2a013291d61af2
X-GitHub-Login: TheRealRobin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/teamspeak/client6.nix    | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client6.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client6.nix
index 7db971c3e6c3..9312d0ab7140 100644
--- a/pkgs/applications/networking/instant-messengers/teamspeak/client6.nix
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/client6.nix
@@ -98,7 +98,12 @@ stdenv.mkDerivation rec {
     cp logo-256.png $out/share/icons/hicolor/64x64/apps/${pname}.png
 
     makeWrapper $out/share/${pname}/TeamSpeak $out/bin/TeamSpeak \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ udev libGL ]}"
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          udev
+          libGL
+        ]
+      }"
 
     runHook postInstall
   '';
