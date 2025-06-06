From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphhopper: fix and enable strictDeps
Date: Fri, 06 Jun 2025 21:06:47 +0000
Message-ID: <414587.patch.ac3378365628@nixpkgs.nixlore.dev>
In-Reply-To: <414587@nixpkgs.nixlore.dev>
References: <414587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414587/commits/ac3378365628e229737c15ec03f84fc72a1037a7
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphhopper/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/graphhopper/package.nix b/pkgs/by-name/gr/graphhopper/package.nix
index 95d3e7e3b4ff..b4dd2b989b11 100644
--- a/pkgs/by-name/gr/graphhopper/package.nix
+++ b/pkgs/by-name/gr/graphhopper/package.nix
@@ -68,11 +68,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   version = version.patch;
 
-  buildInputs = [
+  nativeBuildInputs = [
     makeWrapper
     maven
   ];
 
+  strictDeps = true;
+
   configurePhase = ''
     runHook preConfigure
 
