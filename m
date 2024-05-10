From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ryzen-monitor-ng: remove custom installPhase in favor of makeFlags
Date: Fri, 10 May 2024 06:28:54 +0000
Message-ID: <310507.patch.ffa2521acbd4@nixpkgs.nixlore.dev>
In-Reply-To: <310507@nixpkgs.nixlore.dev>
References: <310507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310507/commits/ffa2521acbd4369355fd3495212a53c2f56d6abe
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ry/ryzen-monitor-ng/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ry/ryzen-monitor-ng/package.nix b/pkgs/by-name/ry/ryzen-monitor-ng/package.nix
index 570cc9ca3cf4..7c8f577e5eef 100644
--- a/pkgs/by-name/ry/ryzen-monitor-ng/package.nix
+++ b/pkgs/by-name/ry/ryzen-monitor-ng/package.nix
@@ -22,14 +22,9 @@ stdenv.mkDerivation {
     make clean
   '';
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    mv ./src/ryzen_monitor $out/bin
-
-    runHook postInstall
-  '';
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
 
   meta = with lib; {
     description = "Access Ryzen SMU information exposed by the ryzen_smu driver";
