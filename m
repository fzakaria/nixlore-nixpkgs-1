From: "danielgafni" <danielgafni16@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nebius-cli: init at 0.12.16
Date: Tue, 04 Feb 2025 10:37:22 +0000
Message-ID: <379312.patch.71c1376334c4@nixpkgs.nixlore.dev>
In-Reply-To: <379312@nixpkgs.nixlore.dev>
References: <379312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379312/commits/71c1376334c4c639d78dbea52514633504b7aac7
X-GitHub-Login: danielgafni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nebius-cli/package.nix | 62 ++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ne/nebius-cli/package.nix

diff --git a/pkgs/by-name/ne/nebius-cli/package.nix b/pkgs/by-name/ne/nebius-cli/package.nix
new file mode 100644
index 000000000000..dee1f84481bc
--- /dev/null
+++ b/pkgs/by-name/ne/nebius-cli/package.nix
@@ -0,0 +1,62 @@
+{ lib, stdenv, fetchurl, makeWrapper, installShellFiles }:
+
+let
+  version = "0.12.16";
+  hash = "sha256-LaFcU8jzgDc3TVAosJMZ5JN7PhgminNURisZG5/CflY=";
+
+  os = if stdenv.isDarwin then "darwin" else "linux";
+  arch = if stdenv.isAarch64 then "arm64" else "x86_64";
+  pname = "nebius-cli";
+
+  storageBase = "https://storage.eu-north1.nebius.cloud/cli";
+in stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchurl {
+    urls = [ "${storageBase}/release/${version}/${os}/${arch}/nebius" ];
+    inherit hash;
+  };
+
+  nativeBuildInputs = [ makeWrapper installShellFiles ];
+
+  # Because this is just a downloaded binary, no unpack or build steps needed.
+  dontUnpack = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -m755 $src $out/bin/nebius
+
+    runHook postInstall
+  '';
+
+  postInstall =
+    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      $out/bin/nebius completion zsh > completion.zsh
+      $out/bin/nebius completion bash > completion.bash
+      $out/bin/nebius completion fish > completion.fish
+
+      installShellCompletion --cmd nebius completion.zsh completion.bash completion.fish
+    '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/nebius version
+  '';
+
+  meta = with lib; {
+    description = "Command-line interface for the Nebius AI Cloud Platform";
+    homepage = "https://docs.nebius.com/cli";
+    platforms = platforms.unix;
+    # Mark as a downloaded binary
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    maintainers = [{
+      email = "danielgafni16@gmail.com";
+      name = "Daniel Gafni";
+    }];
+    mainProgram = "nebius";
+  };
+}
