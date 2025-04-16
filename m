From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brutespray: 1.8.1 -> 2.3.1
Date: Wed, 16 Apr 2025 07:17:17 +0000
Message-ID: <399090.patch.ae1b56080d8a@nixpkgs.nixlore.dev>
In-Reply-To: <399090@nixpkgs.nixlore.dev>
References: <399090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399090/commits/ae1b56080d8aaa72a67f995c65f4d46fbc4d4773
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brutespray/package.nix | 39 +++++++++-----------------
 1 file changed, 13 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/br/brutespray/package.nix b/pkgs/by-name/br/brutespray/package.nix
index 910deace049e..3e94c0ed5fe7 100644
--- a/pkgs/by-name/br/brutespray/package.nix
+++ b/pkgs/by-name/br/brutespray/package.nix
@@ -1,47 +1,34 @@
 {
   lib,
-  stdenv,
-  python3,
+  buildGoModule,
   fetchFromGitHub,
-  makeWrapper,
+  makeBinaryWrapper,
   medusa,
 }:
 
-stdenv.mkDerivation rec {
+buildGoModule (finalAttrs: {
   pname = "brutespray";
-  version = "1.8.1";
+  version = "2.3.1";
 
   src = fetchFromGitHub {
     owner = "x90skysn3k";
     repo = "brutespray";
-    rev = "brutespray-${version}";
-    sha256 = "sha256-O9HOsj0R6oHI7jjG4FBqbrSAQSVomgeD7tyPDNCNmIo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oH7Gun/nKScv2buLwM6faiz9/3sl9l4JzkKbdTnGz0Q=";
   };
 
-  postPatch = ''
-    substituteInPlace brutespray.py \
-      --replace "/usr/share/brutespray" "$out/share/brutespray"
-  '';
+  vendorHash = "sha256-TBLjCXb1W5FHBrzxBI0/3NMuM9eCizLiz489jyZsEso=";
 
-  dontBuild = true;
-  nativeBuildInputs = [
-    python3.pkgs.wrapPython
-    makeWrapper
-  ];
-  buildInputs = [ python3 ];
+  nativeBuildInputs = [ makeBinaryWrapper ];
 
-  installPhase = ''
-    install -Dm0755 brutespray.py $out/bin/brutespray
-    patchShebangs $out/bin
-    patchPythonScript $out/bin/brutespray
+  postInstall = ''
     wrapProgram $out/bin/brutespray \
       --prefix PATH : ${lib.makeBinPath [ medusa ]}
-
     mkdir -p $out/share/brutespray
-    cp -r wordlist/ $out/share/brutespray/wordlist
+    cp -r wordlist $out/share/brutespray/wordlist
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/x90skysn3k/brutespray";
     description = "Tool to do brute-forcing from Nmap output";
     mainProgram = "brutespray";
@@ -49,7 +36,7 @@ stdenv.mkDerivation rec {
       This tool automatically attempts default credentials on found services
       directly from Nmap output.
     '';
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
