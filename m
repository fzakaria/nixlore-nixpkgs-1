From: "Abdullah Imad" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mxw: init at 0.1.2
Date: Wed, 12 Feb 2025 00:03:47 +0000
Message-ID: <381313.patch.f34f403bf5c2@nixpkgs.nixlore.dev>
In-Reply-To: <381313@nixpkgs.nixlore.dev>
References: <381313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381313/commits/f34f403bf5c2637266330443a60b965d2f202a00
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mx/mxw/package.nix | 36 +++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/mx/mxw/package.nix

diff --git a/pkgs/by-name/mx/mxw/package.nix b/pkgs/by-name/mx/mxw/package.nix
new file mode 100644
index 000000000000..667d2c32f071
--- /dev/null
+++ b/pkgs/by-name/mx/mxw/package.nix
@@ -0,0 +1,36 @@
+{
+  cargo,
+  fetchFromGitHub,
+  pkg-config,
+  nix-update-script,
+  rustPlatform,
+  systemd,
+  lib,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "mxw";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "dkbednarczyk";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-iac7MpZASdmgh4bEobBLA6iMb2GhW6SqOzHMpVD8eWw=";
+  };
+
+  nativeBuildInputs = [pkg-config];
+
+  buildInputs = [cargo systemd];
+
+  cargoHash = "sha256-LBrWBrdY6c5U9SIQEPNC5tE3d3bffeuZndFPwxtEetA=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "";
+    homepage = "https://github.com/dkbednarczyk/mxw";
+    license = licenses.mit;
+    maintainers = with maintainers; [imadnyc];
+    platforms = platforms.linux;
+  };
+}
