From: =?utf-8?q?Fabian_Vi=C3=B6l?= <f.vioel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] litra: init at 2.2.0
Date: Tue, 20 May 2025 07:52:57 +0000
Message-ID: <408988.patch.b716527125c1@nixpkgs.nixlore.dev>
In-Reply-To: <408988@nixpkgs.nixlore.dev>
References: <408988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408988/commits/b716527125c14661da5d2cebefc3602632914f34
X-GitHub-Login: Sh3Rm4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/litra/package.nix | 47 +++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/li/litra/package.nix

diff --git a/pkgs/by-name/li/litra/package.nix b/pkgs/by-name/li/litra/package.nix
new file mode 100644
index 000000000000..d650d072527a
--- /dev/null
+++ b/pkgs/by-name/li/litra/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  rustPlatform,
+  udev,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "litra";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "timrogers";
+    repo = "litra-rs";
+    tag = "v${version}";
+    hash = "sha256-0BwtC2gFdt8rri5WGGdqMThPdax/UrZRfpCykWMydhA=";
+  };
+
+  cargoHash = "sha256-0T2oq+f7KwNn2nZVEsFBDEt2sRHe/Loq4zVx6jT7/us=";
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
+    description = "Control your Logitech Litra light from the command line";
+    homepage = "https://github.com/timrogers/litra-rs";
+    license = lib.licenses.mit;
+    mainProgram = "litra";
+    maintainers = with lib.maintainers; [
+      sh3rm4n
+    ];
+    platforms = with lib.platforms; linux ++ darwin;
+  };
+}
