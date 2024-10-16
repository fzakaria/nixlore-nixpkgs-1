From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluetui: init at 0.5.1
Date: Wed, 16 Oct 2024 01:12:51 +0000
Message-ID: <348939.patch.f5f0355d3e6c@nixpkgs.nixlore.dev>
In-Reply-To: <348939@nixpkgs.nixlore.dev>
References: <348939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348939/commits/f5f0355d3e6c1f3c64000ca67012d465ebbc1f0e
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluetui/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/bl/bluetui/package.nix

diff --git a/pkgs/by-name/bl/bluetui/package.nix b/pkgs/by-name/bl/bluetui/package.nix
new file mode 100644
index 000000000000..4d96d24fd1fe
--- /dev/null
+++ b/pkgs/by-name/bl/bluetui/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  dbus,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "bluetui";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "pythops";
+    repo = "bluetui";
+    rev = "v${version}";
+    hash = "sha256-9svPIZzKuI4XBlxBsKucGLdX2dkfAy9ERT5oj8Su9TM=";
+  };
+
+  cargoHash = "sha256-w6rrZQNu5kLKEWSXFa/vSqwm76zWZug/ZqztMDY7buE=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus
+  ];
+
+  meta = {
+    description = "TUI for managing bluetooth on Linux";
+    homepage = "https://github.com/pythops/bluetui";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ donovanglover ];
+    mainProgram = "bluetui";
+    platforms = lib.platforms.linux;
+  };
+}
