From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isrcsubmit: 2.1.0 -> 2.1.0-unstable-2023-08-10
Date: Sat, 15 Mar 2025 23:15:08 +0000
Message-ID: <390246.patch.463af127de3d@nixpkgs.nixlore.dev>
In-Reply-To: <390246@nixpkgs.nixlore.dev>
References: <390246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390246/commits/463af127de3de06fd7d45d209bada43ab4676e3b
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the long-broken build and adds the keyring python library,
which is an optional dependency for isrcsubmit to not have to enter the
musicbrainz password every time.
---
 pkgs/by-name/is/isrcsubmit/package.nix | 41 ++++++++++++++++++--------
 1 file changed, 29 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/is/isrcsubmit/package.nix b/pkgs/by-name/is/isrcsubmit/package.nix
index a679ecea7340..f22aa5f4f5d8 100644
--- a/pkgs/by-name/is/isrcsubmit/package.nix
+++ b/pkgs/by-name/is/isrcsubmit/package.nix
@@ -2,30 +2,47 @@
   lib,
   fetchFromGitHub,
   python3Packages,
+  nix-update-script,
+  withKeyring ? true,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication {
   pname = "isrcsubmit";
-  version = "2.1.0";
+  version = "2.1.0-unstable-2023-08-10";
 
   src = fetchFromGitHub {
     owner = "JonnyJD";
     repo = "musicbrainz-isrcsubmit";
-    rev = "v${version}";
-    sha256 = "1lqs4jl2xv1zxmf0xsihk9rxzx2awq87g51vd7y3cq1vhj1icxqa";
+    rev = "8f4c3b9f9b8f983443d58fba381baaa3a74edad7";
+    hash = "sha256-6SJt0wtXC49Eh6g7DBy73MeCueF7CRuCvYC27es1qAM=";
   };
 
-  propagatedBuildInputs = with python3Packages; [
-    musicbrainzngs
-    discid
-  ];
+  postPatch = ''
+    # Change binary name to isrcsubmit so that `import isrcsubmit` in the wrapper doesn't fail
+    substituteInPlace setup.py --replace-fail "'isrcsubmit.py=isrcsubmit:main'," "'isrcsubmit=isrcsubmit:main',"
+    # Set default argument for main, which is set `if __name__ == '__main__'` upstream
+    substituteInPlace isrcsubmit.py --replace-fail "main(argv):" "main(argv=sys.argv):"
+  '';
 
-  meta = with lib; {
-    # drutil is required on Darwin, which does not seem to be available in nixpkgs
-    broken = true; # 2022-11-16
+  dependencies =
+    with python3Packages;
+    [
+      musicbrainzngs
+      discid
+    ]
+    ++ lib.optional withKeyring [
+      keyring
+    ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
     description = "Script to submit ISRCs from disc to MusicBrainz";
-    license = licenses.gpl3Plus;
+    license = lib.licenses.gpl3Plus;
     homepage = "http://jonnyjd.github.io/musicbrainz-isrcsubmit/";
     maintainers = [ ];
+    mainProgram = "isrcsubmit";
   };
 }
