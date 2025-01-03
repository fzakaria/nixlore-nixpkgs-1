From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] easel: init at 0.49
Date: Fri, 03 Jan 2025 04:58:29 +0000
Message-ID: <370495.patch.0890b8133312@nixpkgs.nixlore.dev>
In-Reply-To: <370495@nixpkgs.nixlore.dev>
References: <370495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370495/commits/0890b8133312e2aeef7e3d5529ad7e8e692cae20
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easel/package.nix | 49 +++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ea/easel/package.nix

diff --git a/pkgs/by-name/ea/easel/package.nix b/pkgs/by-name/ea/easel/package.nix
new file mode 100644
index 000000000000..d172f891eb69
--- /dev/null
+++ b/pkgs/by-name/ea/easel/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  perl,
+  python3,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "easel";
+  version = "0.49";
+
+  src = fetchFromGitHub {
+    owner = "EddyRivasLab";
+    repo = "easel";
+    tag = "easel-${finalAttrs.version}";
+    hash = "sha256-NSKy7ptNYR0K/VFJNv+5TGWdC1ZM4Y5i/3L+3Coj/sg=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    perl
+    python3
+  ];
+
+  preCheck = ''
+    patchShebangs devkit/sqc
+  '';
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Sequence analysis library used by Eddy/Rivas lab code";
+    homepage = "https://github.com/EddyRivasLab/easel";
+    license = lib.licenses.bsd2;
+    mainProgram = "easel";
+    maintainers = with lib.maintainers; [ natsukium ];
+    platforms = lib.platforms.unix;
+  };
+})
