From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bbox-services: init at 0.6.1
Date: Mon, 19 Aug 2024 13:49:24 +0000
Message-ID: <335821.patch.ba60b1c1948a@nixpkgs.nixlore.dev>
In-Reply-To: <335821@nixpkgs.nixlore.dev>
References: <335821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335821/commits/ba60b1c1948a493ecc9e9ff6d9424cc207040708
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bb/bbox-services/package.nix | 41 +++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/bb/bbox-services/package.nix

diff --git a/pkgs/by-name/bb/bbox-services/package.nix b/pkgs/by-name/bb/bbox-services/package.nix
new file mode 100644
index 000000000000..a7ad2cd5d9ed
--- /dev/null
+++ b/pkgs/by-name/bb/bbox-services/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  protobuf,
+  darwin,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "bbox-services";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "bbox-services";
+    repo = "bbox";
+    rev = "v${version}";
+    hash = "sha256-NI6EL9UPqv1OtvEySGpk1jfHOykOvkTELkH+qR3dL3w=";
+  };
+
+  cargoHash = "sha256-ofby7fHgybRE4inx0n28glwqHcddKTo+hKN/JkmR22I=";
+
+  nativeBuildInputs = [
+    protobuf
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
+
+  meta = with lib; {
+    description = "Composable spatial services";
+    homepage = "https://www.bbox.earth/";
+    changelog = "https://github.com/bbox-services/bbox/blob/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = teams.geospatial.members;
+    mainProgram = "";  # FIXME
+    platforms = platforms.unix;
+  };
+}
