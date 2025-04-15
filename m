From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spike-spiffe: init at 0.3.24
Date: Tue, 15 Apr 2025 23:41:44 +0000
Message-ID: <399021.patch.d11d4e082aed@nixpkgs.nixlore.dev>
In-Reply-To: <399021@nixpkgs.nixlore.dev>
References: <399021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399021/commits/d11d4e082aed184771689d98ef56a7f95d758e22
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/spiffe/spike
---
 pkgs/by-name/sp/spike-spiffe/package.nix | 60 ++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/sp/spike-spiffe/package.nix

diff --git a/pkgs/by-name/sp/spike-spiffe/package.nix b/pkgs/by-name/sp/spike-spiffe/package.nix
new file mode 100644
index 000000000000..8ddf0c57aac8
--- /dev/null
+++ b/pkgs/by-name/sp/spike-spiffe/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "spike-spiffe";
+  version = "0.3.24";
+
+  src = fetchFromGitHub {
+    owner = "spiffe";
+    repo = "spike";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-V5zv9z5RznZNxLxD6R4n5AjlVRTX1THpeAy5hq1O4hY=";
+  };
+
+  vendorHash = "sha256-eaWeb6HE/vhsIkldmPlgZ4x6gtoVm5myiTA+NTSWbWI=";
+
+  subPackages = [
+    "app/keeper/cmd"
+    "app/nexus/cmd"
+    "app/spike/cmd"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  # Spike incorrectly names all of their binaries cmd
+  # Let's work around this with our own installer
+  buildPhase = ''
+    runHook preBuild
+
+    ${lib.concatMapStringsSep "\n" (sp: ''
+      echo "Building subPackage ./${sp}"
+      go build \
+        -p "$NIX_BUILD_CORES" \
+        -ldflags "${toString finalAttrs.ldflags}" \
+        -o "$out/bin/${lib.elemAt (lib.splitString "/" sp) 1}" \
+        ./${sp}
+    '') finalAttrs.subPackages}
+
+    runHook postBuild
+  '';
+
+  doCheck = false; # Doesn't work with our custom buildPhase
+
+  meta = {
+    description = ''
+      SPIKE is a lightweight secrets store that uses SPIFFE as its identity control plane.
+      It protects your secrets and helps your ops, SREs, and sysadmins manage sensitive data securely with minimal overhead
+    '';
+    homepage = "https://spike.ist";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ kranzes ];
+    mainProgram = "spike";
+  };
+})
