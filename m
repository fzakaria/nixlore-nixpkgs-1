From: "DataHearth" <dev@antoine-langlois.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-secret: 0.5.0 -> 0.5.0-unstable-09-12-2024
Date: Mon, 16 Dec 2024 15:23:59 +0000
Message-ID: <365629.patch.4097e5e72677@nixpkgs.nixlore.dev>
In-Reply-To: <365629@nixpkgs.nixlore.dev>
References: <365629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365629/commits/4097e5e7267740dd129800daeed221e9efeb72a5
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-secret/package.nix | 47 +++++++++++++++-----------
 1 file changed, 28 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/gi/git-secret/package.nix b/pkgs/by-name/gi/git-secret/package.nix
index 774eb3f825ba..de44cf13d015 100644
--- a/pkgs/by-name/gi/git-secret/package.nix
+++ b/pkgs/by-name/gi/git-secret/package.nix
@@ -6,40 +6,49 @@
   git,
   gnupg,
   gawk,
+  installShellFiles,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "git-secret";
-  version = "0.5.0";
+  version = "0.5.0-unstable-2024-12-09";
 
   src = fetchFromGitHub {
     repo = "git-secret";
     owner = "sobolevn";
-    rev = "v${version}";
-    sha256 = "sha256-Vdlv3H99BZcT1O66ZCpq5olENOaUSubx58B1PQ/OlMU=";
+    rev = "fdc5e755b34569b0ad3d84a85e611afbb86c4db5";
+    hash = "sha256-SN6Xpkc8bd1yuvUMlKaXb5M1ts1JxZynVa5GHBKyOjw=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
 
-  installPhase = ''
-    install -D git-secret $out/bin/git-secret
+  installPhase =
+    let
+      binPath = lib.makeBinPath [
+        git
+        gnupg
+        gawk
+      ];
+    in
+    ''
+      runHook preInstall
 
-    wrapProgram $out/bin/git-secret \
-      --prefix PATH : "${
-        lib.makeBinPath [
-          git
-          gnupg
-          gawk
-        ]
-      }"
+      installBin git-secret
+      wrapProgram "$out/bin/git-secret" --prefix PATH : "${binPath}"
 
-    mkdir $out/share
-    cp -r man $out/share
-  '';
+      shopt -s extglob
+      installManPage man/**/!(*.md)
+      shopt -u extglob
+
+      runHook postInstall
+    '';
 
   meta = {
     description = "Bash-tool to store your private data inside a git repository";
-    homepage = "https://git-secret.io";
+    homepage = "https://sobolevn.me/git-secret/";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.lo1tuma ];
     platforms = lib.platforms.all;
