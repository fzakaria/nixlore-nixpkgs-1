From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] find-my-device-server: init at 0.5.0-unstable-2024-07-17
Date: Sun, 14 Jul 2024 03:26:18 +0000
Message-ID: <326998.patch.4323f2702875@nixpkgs.nixlore.dev>
In-Reply-To: <326998@nixpkgs.nixlore.dev>
References: <326998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326998/commits/4323f2702875db9afc6a3743adddd7605dc05a94
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fi/find-my-device-server/package.nix      | 75 +++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/fi/find-my-device-server/package.nix

diff --git a/pkgs/by-name/fi/find-my-device-server/package.nix b/pkgs/by-name/fi/find-my-device-server/package.nix
new file mode 100644
index 000000000000..3d8a4550b26b
--- /dev/null
+++ b/pkgs/by-name/fi/find-my-device-server/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitLab,
+  objectbox-c,
+  nix-update-script,
+  buildNpmPackage,
+}:
+let
+  pname = "find-my-device-server";
+  version = "0.5.0-unstable-2024-07-17";
+
+  src = fetchFromGitLab {
+    owner = "Nulide";
+    repo = "FindMyDeviceServer";
+    rev = "688c5fa945510681a470c8a30e8729e267ec8f3e";
+    hash = "sha256-k3qoRxDLGrdoLwAeVCXaghJoPHQoPASp5sB6lycKE3I=";
+  };
+
+  frontend = buildNpmPackage {
+    inherit version;
+    pname = "${pname}-webapp";
+    src = "${src}/web";
+
+    npmDepsHash = "sha256-0YUd2SEd4X9tyqI5qtt6FlBlLPUKjehNNM2dTL8ctTQ=";
+
+    buildPhase = ''
+      runHook preBuild
+
+      npm install
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+      cp -r * -t $out
+
+      runHook postInstall
+    '';
+
+  };
+in
+
+buildGoModule {
+  inherit pname version src;
+
+  vendorHash = "sha256-GRgj4ulY+fYzz2Ymk1jbMlV6M0U/OsKWT5Ci6rWnVLA=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  buildInputs = [ objectbox-c ];
+
+  postInstall = ''
+    mv $out/bin/{cmd,fmdserver}
+
+    mkdir -p $out/share/find-my-device-server/
+    cp -r ${frontend}/* -t $out/share/find-my-device-server/
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Server to communicate with the FindMyDevice app and save the latest (encrypted) location";
+    homepage = "https://gitlab.com/Nulide/FindMyDeviceServer";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ eclairevoyant ];
+    mainProgram = "fmd";
+  };
+}
