From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] below: minor packaging improvements
Date: Tue, 18 Mar 2025 10:48:00 +0000
Message-ID: <390925.patch.0b45fab6929f@nixpkgs.nixlore.dev>
In-Reply-To: <390925@nixpkgs.nixlore.dev>
References: <390925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390925/commits/0b45fab6929fbc6032c6b865c1f45b721c785137
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Removed with lib; statement from meta;
- rev -> tag
- sha256 -> hash

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/be/below/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/be/below/package.nix b/pkgs/by-name/be/below/package.nix
index 9478efa68fd3..ac259159db07 100644
--- a/pkgs/by-name/be/below/package.nix
+++ b/pkgs/by-name/be/below/package.nix
@@ -16,14 +16,16 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "facebookincubator";
     repo = "below";
-    rev = "v${version}";
-    sha256 = "sha256-87Fdx3Jqi3dNWM5DZl+UYs031qn2DoiiWd3IysT/glQ=";
+    tag = "v${version}";
+    hash = "sha256-87Fdx3Jqi3dNWM5DZl+UYs031qn2DoiiWd3IysT/glQ=";
   };
 
   useFetchCargoVendor = true;
   cargoHash = "sha256-iRDe3zg7tfEYGLCRY6bJ6OdoT8ej0MB/vteCIf5xqNA=";
 
-  prePatch = ''sed -i "s,ExecStart=.*/bin,ExecStart=$out/bin," etc/below.service'';
+  prePatch = ''
+    sed -i "s,ExecStart=.*/bin,ExecStart=$out/bin," etc/below.service
+  '';
   postInstall = ''
     install -d $out/lib/systemd/system
     install -t $out/lib/systemd/system etc/below.service
@@ -48,11 +50,11 @@ rustPlatform.buildRustPackage rec {
   # needs /sys/fs/cgroup
   doCheck = false;
 
-  meta = with lib; {
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ globin ];
+  meta = {
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ globin ];
     description = "Time traveling resource monitor for modern Linux systems";
-    license = licenses.asl20;
+    license = lib.licenses.asl20;
     homepage = "https://github.com/facebookincubator/below";
     mainProgram = "below";
   };
