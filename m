From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gose: init at 0.8.0
Date: Thu, 07 Nov 2024 07:14:00 +0000
Message-ID: <354159.patch.6347c8ba51d0@nixpkgs.nixlore.dev>
In-Reply-To: <354159@nixpkgs.nixlore.dev>
References: <354159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354159/commits/6347c8ba51d027b7751daa80555695533f0482d1
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gose/package.nix | 80 ++++++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/go/gose/package.nix

diff --git a/pkgs/by-name/go/gose/package.nix b/pkgs/by-name/go/gose/package.nix
new file mode 100644
index 000000000000..747d054878e7
--- /dev/null
+++ b/pkgs/by-name/go/gose/package.nix
@@ -0,0 +1,80 @@
+{
+  buildGoModule,
+  buildNpmPackage,
+  nix-update-script,
+  versionCheckHook,
+  fetchFromGitHub,
+  lib,
+}:
+let
+  version = "0.8.0";
+  rev = "a1e92b4bcdaf81d5b5e8f3edab60e33549e9009b";
+
+  src = fetchFromGitHub {
+    repo = "gose";
+    owner = "stv0g";
+    inherit rev;
+    hash = "sha256-Vcp9gMJ296KS8OFOIcWvvYrS+LrOVlN3KN20yJxoo5U=";
+  };
+
+  frontend = buildNpmPackage {
+    pname = "gose-frontend";
+    inherit version;
+    src = "${src}/frontend";
+
+    npmDepsHash = "sha256-p24s2SgCL8E9vUoZEyWSrd15IdkprneAXS7dwb7UbyA=";
+
+    installPhase = ''
+      runHook preInstall
+      find ./dist
+      mkdir $out
+      cp -r dist/* $out/
+      runHook postInstall
+    '';
+  };
+in
+buildGoModule {
+  pname = "gose";
+  inherit version;
+  inherit src;
+
+  vendorHash = "sha256-U/umJ6McCuD0HARVMj1JXHOpVxcph16z7Y7i47Nf3cg=";
+
+  CGO_ENABLED = 0;
+
+  postInstall = ''
+    mv $out/bin/cmd $out/bin/gose
+  '';
+
+  tags = [ "embed" ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+    "-X main.commit=${rev}"
+    "-X main.builtBy=Nix"
+  ];
+
+  # Skipping test which relies on internet services.
+  checkFlags = "-skip TestShortener";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "-version";
+  doInstallCheck = true;
+
+  prePatch = ''
+    cp -r ${frontend} frontend/dist
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modern and scalable file-uploader focusing on scalability and simplicity";
+    homepage = "https://github.com/stv0g/gose";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ stv0g ];
+    mainProgram = "gose";
+  };
+}
