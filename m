From: =?utf-8?q?Fabian_Vi=C3=B6l?= <f.vioel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] litra-autotoggle: init at 0.6.1
Date: Tue, 20 May 2025 07:52:58 +0000
Message-ID: <408988.patch.2a5130e87d3b@nixpkgs.nixlore.dev>
In-Reply-To: <408988@nixpkgs.nixlore.dev>
References: <408988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408988/commits/2a5130e87d3b528d2f279b366bee45dde2338238
X-GitHub-Login: Sh3Rm4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/litra-autotoggle/package.nix | 47 ++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/li/litra-autotoggle/package.nix

diff --git a/pkgs/by-name/li/litra-autotoggle/package.nix b/pkgs/by-name/li/litra-autotoggle/package.nix
new file mode 100644
index 000000000000..178a13c3c377
--- /dev/null
+++ b/pkgs/by-name/li/litra-autotoggle/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  udev,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "litra-autotoggle";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "timrogers";
+    repo = "litra-autotoggle";
+    tag = "v${version}";
+    hash = "sha256-CoP9t8uvErvP3sU51pfsjsY/xp/zXNVcgXP8WmONz60=";
+  };
+
+  cargoHash = "sha256-MCabivlj8ye8WKMFJ9oP5+J72D8Ib0xlYEOjLCUKjYg=";
+
+  passthru.updateScript = nix-update-script { };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    udev
+  ];
+
+  postInstall = ''
+    mkdir -p $out/etc/udev/rules.d
+    cp *.rules $out/etc/udev/rules.d
+  '';
+
+  meta = {
+    description = "Automatically sync your Logitech Litra light with your webcam";
+    homepage = "https://github.com/timrogers/litra-autotoggle";
+    license = lib.licenses.mit;
+    mainProgram = "litra-autotoggle";
+    maintainers = with lib.maintainers; [
+      sh3rm4n
+    ];
+    platforms = with lib.platforms; linux ++ darwin;
+  };
+}
