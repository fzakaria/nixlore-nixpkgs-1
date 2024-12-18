From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirpstack-gateway-mesh: init at 4.0.1
Date: Wed, 18 Dec 2024 00:49:41 +0000
Message-ID: <366030.patch.33a7777925cd@nixpkgs.nixlore.dev>
In-Reply-To: <366030@nixpkgs.nixlore.dev>
References: <366030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366030/commits/33a7777925cd38433b90239fce532261db20206c
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ch/chirpstack-gateway-mesh/package.nix    | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ch/chirpstack-gateway-mesh/package.nix

diff --git a/pkgs/by-name/ch/chirpstack-gateway-mesh/package.nix b/pkgs/by-name/ch/chirpstack-gateway-mesh/package.nix
new file mode 100644
index 000000000000..88904fd3a7bd
--- /dev/null
+++ b/pkgs/by-name/ch/chirpstack-gateway-mesh/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+  protobuf,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "chirpstack-gateway-mesh";
+  version = "4.0.1";
+
+  src = fetchFromGitHub {
+    owner = "chirpstack";
+    repo = "chirpstack-gateway-mesh";
+    tag = "v${version}";
+    hash = "sha256-AmIKAEAUO33FIipy478JIjjqGfy/2GA1UymE9BZ86VQ=";
+  };
+
+  cargoHash = "sha256-IHft2/zjZoWkOeJpA7YKaSfyqPsd/3h7NZlW0irxPXA=";
+
+  nativeBuildInputs = [ protobuf ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Turn LoRa gateways into a relays for extending the range of LoRa networks";
+    homepage = "https://www.chirpstack.io/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.stv0g ];
+    mainProgram = "chirpstack-gateway-mesh";
+  };
+}
