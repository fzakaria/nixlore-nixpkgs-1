From: "maryjane" <ndukauba.oluchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] atomic-server: init at 0.40.0
Date: Mon, 28 Apr 2025 18:59:03 +0000
Message-ID: <402598.patch.d9deae840390@nixpkgs.nixlore.dev>
In-Reply-To: <402598@nixpkgs.nixlore.dev>
References: <402598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402598/commits/d9deae840390dde486064fb436199f9c375ae37a
X-GitHub-Login: OluchiTheAnalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atomic-server/package.nix | 45 +++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/at/atomic-server/package.nix

diff --git a/pkgs/by-name/at/atomic-server/package.nix b/pkgs/by-name/at/atomic-server/package.nix
new file mode 100644
index 000000000000..35cb56d7cb1e
--- /dev/null
+++ b/pkgs/by-name/at/atomic-server/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  atomic-browser,
+  nix-update-script,
+  nasm,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "atomic-server";
+  version = "0.40.0";
+
+  src = fetchFromGitHub {
+    owner = "atomicdata-dev";
+    repo = "atomic-server";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-iZRKgRQL/+6RavFMWEugpd8+sWgXgE+itqak5BZe51s=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-Lf3IjITpfAhPAznUNZyl1WJtWxNUmySPlzvsPHl7t68=";
+
+  postUnpack = ''
+    mkdir -p source/server/assets_tmp
+    cp -r ${atomic-browser}/* source/server/assets_tmp
+  '';
+  passthru.updateScript = nix-update-script { };
+
+  nativeBuildInputs = [ nasm ];
+
+  doCheck = false; # TODO(jl): broken upstream
+
+  meta = {
+    description = "Reference implementation for the Atomic Data specification";
+    homepage = "https://docs.atomicdata.dev";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    mainProgram = "atomic-server";
+    teams = with lib.teams; [ ngi ];
+    maintainers = with lib.maintainers; [
+      oluchitheanalyst
+    ];
+  };
+})
