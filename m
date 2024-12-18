From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] nextcloud30Packages.apps.recognize: s/buildInputs/nativeBuildInputs/
Date: Wed, 18 Dec 2024 18:07:50 +0000
Message-ID: <366241.patch.3554cc8bc6ec@nixpkgs.nixlore.dev>
In-Reply-To: <366241@nixpkgs.nixlore.dev>
References: <366241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366241/commits/3554cc8bc6ec249e572da9dee371532ab9961119
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7c9903f45348ac02db3f29271b882bd03b616701)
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
 
