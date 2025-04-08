From: "cr0n" <cr0n@cypherpunks.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] necesse-server: init at 0.31.1-17664948
Date: Tue, 08 Apr 2025 23:11:20 +0000
Message-ID: <397234.patch.65fe8ff3059b@nixpkgs.nixlore.dev>
In-Reply-To: <397234@nixpkgs.nixlore.dev>
References: <397234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397234/commits/65fe8ff3059b4a1a6ca67f89a0048993a888360c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dedicated server for Necesse. Release notes for this version:
https://steamcommunity.com/games/1169040/announcements/detail/534344040319026817

(cherry picked from commit 3b9649b2adf7ae426cd6e153c35e8c1a0879af09)
---
 pkgs/by-name/ne/necesse-server/package.nix | 51 ++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ne/necesse-server/package.nix

diff --git a/pkgs/by-name/ne/necesse-server/package.nix b/pkgs/by-name/ne/necesse-server/package.nix
new file mode 100644
index 000000000000..49cffba090e0
--- /dev/null
+++ b/pkgs/by-name/ne/necesse-server/package.nix
@@ -0,0 +1,51 @@
+{
+  fetchzip,
+  jre,
+  lib,
+  stdenvNoCC,
+}:
+
+let
+  version = "0.31.1-17664948";
+  urlVersion = lib.replaceStrings [ "." ] [ "-" ] version;
+
+in
+stdenvNoCC.mkDerivation {
+  pname = "necesse-server";
+  inherit version;
+
+  src = fetchzip {
+    url = "https://necessegame.com/content/server/${urlVersion}/necesse-server-linux64-${urlVersion}.zip";
+    hash = "sha256-H7/fc3zkuEMuv9Uq00TLSLF4rT8+UWsofnuCFrmUtjU=";
+  };
+
+  # removing packaged jre since we use our own
+  postUnpack = ''
+    rm -rf "$sourceRoot/jre"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -r . $out
+    params='-nogui "$@"'
+    cat >$out/bin/necesse-server <<EOF
+    #! $SHELL -e
+    exec ${lib.getExe jre} -jar $out/Server.jar $params
+    EOF
+    chmod +x $out/bin/necesse-server
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://necessegame.com/server/";
+    description = "Dedicated server for Necesse";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.unfreeRedistributable;
+    mainProgram = "necesse-server";
+    maintainers = with lib.maintainers; [ cr0n ];
+  };
+}
