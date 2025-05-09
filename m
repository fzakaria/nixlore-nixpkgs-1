From: "Francois LaBerge" <francois@localhost.localdomain>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] geoclock: init at 1.0.0
Date: Fri, 09 May 2025 04:20:10 +0000
Message-ID: <405472.patch.e1e19d750e8d@nixpkgs.nixlore.dev>
In-Reply-To: <405472@nixpkgs.nixlore.dev>
References: <405472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405472/commits/e1e19d750e8d1b276ebb818a5b2dd4fb0f288c42
X-GitHub-Login: FGRCL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geoclock/package.nix | 31 ++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ge/geoclock/package.nix

diff --git a/pkgs/by-name/ge/geoclock/package.nix b/pkgs/by-name/ge/geoclock/package.nix
new file mode 100644
index 000000000000..d8718f34a680
--- /dev/null
+++ b/pkgs/by-name/ge/geoclock/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchCrate,
+  rustPlatform,
+  openssl,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "geoclock";
+  version = "1.0.0";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-s23e9shdEnCnyr/LI0MioTW3vkoDZPIwWwJhyFUO7o4=";
+  };
+
+  cargoHash = "sha256-7mApZj3Ksy8Av0W+0+UZQCkH281bSBd4xo8/7JowmHs=";
+  cargoDepsName = finalAttrs.pname;
+
+  meta = {
+    description = "Displays time as calculated by your longitude";
+    homepage = "https://github.com/FGRCL/geoclock";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.fgrcl ];
+  };
+})
