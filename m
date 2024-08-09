From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] nextcloud30Packages.apps.recognize: s/buildInputs/nativeBuildInputs/
Date: Fri, 09 Aug 2024 22:18:09 +0000
Message-ID: <333545.patch.7c9903f45348@nixpkgs.nixlore.dev>
In-Reply-To: <333545@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545/commits/7c9903f45348ac02db3f29271b882bd03b616701
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index 8a1e83edcf30..d72fb41600dd 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -95,13 +95,14 @@ stdenv.mkDerivation rec {
     ln -s ${ffmpeg}/bin/ffmpeg recognize/node_modules/ffmpeg-static/ffmpeg
   '';
 
-  buildInputs = [
+  nativeBuildInputs = lib.optionals useLibTensorflow [
     nodejs
     nodejs.pkgs.node-pre-gyp
     nodejs.pkgs.node-gyp
     python3
     util-linux
   ];
+
   buildPhase = lib.optionalString useLibTensorflow ''
     cd recognize
 
