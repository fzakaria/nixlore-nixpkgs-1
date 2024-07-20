From: "0x5a4" <54070204+0x5a4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-restart: init at 0.2.0
Date: Sat, 20 Jul 2024 10:17:12 +0000
Message-ID: <328635.patch.b26b8512d6a9@nixpkgs.nixlore.dev>
In-Reply-To: <328635@nixpkgs.nixlore.dev>
References: <328635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328635/commits/b26b8512d6a90d35f3102299326545fc7927d81e
X-GitHub-Login: einetuer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-restart/package.nix | 37 ++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/wl/wl-restart/package.nix

diff --git a/pkgs/by-name/wl/wl-restart/package.nix b/pkgs/by-name/wl/wl-restart/package.nix
new file mode 100644
index 000000000000..5fafbbb08896
--- /dev/null
+++ b/pkgs/by-name/wl/wl-restart/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  scdoc,
+  nix-update-script,
+}:
+stdenv.mkDerivation {
+  pname = "wl-restart";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "Ferdi265";
+    repo = "wl-restart";
+    rev = "v0.2.0";
+    hash = "sha256-pMsYLU9pjN2cgz7FxJJwkDHKJt1mIAuagJSBjrPUMAM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    scdoc
+  ];
+
+  cmakeFlags = [ "-DINSTALL_DOCUMENTATION=ON" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "seamlessly restart your wayland compositor when it crashes";
+    mainProgram = "wl-restart";
+    license = lib.licenses.gpl3;
+    homepage = "https://github.com/Ferdi265/wl-restart";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ _0x5a4 ];
+  };
+}
