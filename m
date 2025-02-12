From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zigimports: init at 0.1.0
Date: Wed, 12 Feb 2025 05:50:46 +0000
Message-ID: <381365.patch.483518ffc9e6@nixpkgs.nixlore.dev>
In-Reply-To: <381365@nixpkgs.nixlore.dev>
References: <381365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381365/commits/483518ffc9e6cfe6c57d25296d3445377b97face
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zigimports/package.nix | 39 ++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/zi/zigimports/package.nix

diff --git a/pkgs/by-name/zi/zigimports/package.nix b/pkgs/by-name/zi/zigimports/package.nix
new file mode 100644
index 000000000000..75e40f07299f
--- /dev/null
+++ b/pkgs/by-name/zi/zigimports/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  zig_0_13,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zigimports";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "tusharsadhwani";
+    repo = "zigimports";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2cri+5mhhTQqlkv9db/3CQ3rCMq4yW4drMoRTZBhndE=";
+  };
+
+  nativeBuildInputs = [
+    zig_0_13.hook
+  ];
+
+  # Remove the system suffix on the program name.
+  postInstall = ''
+    mv $out/bin/zigimports{*,}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Automatically remove unused imports and globals from Zig files";
+    homepage = "https://github.com/tusharsadhwani/zigimports";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jmbaur ];
+    mainProgram = "zigimports";
+    inherit (zig_0_13.meta) platforms;
+  };
+})
