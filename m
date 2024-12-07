From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-gmessages: init at 0.5.2
Date: Sat, 07 Dec 2024 22:36:11 +0000
Message-ID: <362958.patch.247f3f8da7db@nixpkgs.nixlore.dev>
In-Reply-To: <362958@nixpkgs.nixlore.dev>
References: <362958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362958/commits/247f3f8da7dbc6523fa99a550e422eabda379605
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-gmessages/package.nix | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ma/mautrix-gmessages/package.nix

diff --git a/pkgs/by-name/ma/mautrix-gmessages/package.nix b/pkgs/by-name/ma/mautrix-gmessages/package.nix
new file mode 100644
index 000000000000..aebbff406f82
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-gmessages/package.nix
@@ -0,0 +1,36 @@
+{
+  fetchFromGitHub,
+  lib,
+  buildGoModule,
+  olm,
+  # This option enables the use of an experimental pure-Go implementation of
+  # the Olm protocol instead of libolm for end-to-end encryption. Using goolm
+  # is not recommended by the mautrix developers, but they are interested in
+  # people trying it out in non-production-critical environments and reporting
+  # any issues they run into.
+  withGoolm ? false,
+}:
+
+buildGoModule rec {
+  pname = "mautrix-gmessages";
+  version = "0.5.2";
+  src = fetchFromGitHub {
+    owner = "mautrix";
+    repo = "gmessages";
+    tag = "v${version}";
+    hash = "sha256-3sx2XxzH/cj2zJIkV9QKKVadxSWwf4YZbdg3p4repqs=";
+  };
+
+  vendorHash = "sha256-8KexkPsRqzlVeYMF0dVgDMS38zQ3i+erQgsdgHDOCF0=";
+
+  buildInputs = lib.optional (!withGoolm) olm;
+  tags = lib.optional withGoolm "goolm";
+
+  meta = {
+    homepage = "https://github.com/mautrix/gmessages";
+    description = "Matrix-Google Messages puppeting bridge";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ xddxdd ];
+    mainProgram = "mautrix-gmessages";
+  };
+}
