From: "Hugo Renard" <hugo.renard@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] autokuma: init at 1.0.0
Date: Tue, 27 May 2025 18:34:07 +0000
Message-ID: <411493.patch.6e3bd7ea41b1@nixpkgs.nixlore.dev>
In-Reply-To: <411493@nixpkgs.nixlore.dev>
References: <411493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411493/commits/6e3bd7ea41b1d96493b7b11bd88a27d2952ce3c9
X-GitHub-Login: hrenard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autokuma/no-doctest.patch | 11 +++++++
 pkgs/by-name/au/autokuma/package.nix      | 39 +++++++++++++++++++++++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/au/autokuma/no-doctest.patch
 create mode 100644 pkgs/by-name/au/autokuma/package.nix

diff --git a/pkgs/by-name/au/autokuma/no-doctest.patch b/pkgs/by-name/au/autokuma/no-doctest.patch
new file mode 100644
index 000000000000..b958bfccbef4
--- /dev/null
+++ b/pkgs/by-name/au/autokuma/no-doctest.patch
@@ -0,0 +1,11 @@
+diff --git a/kuma-client/Cargo.toml b/kuma-client/Cargo.toml
+index 144be59..017e1de 100644
+--- a/kuma-client/Cargo.toml
++++ b/kuma-client/Cargo.toml
+@@ -1,3 +1,6 @@
++[lib]
++doctest = false
++
+ [package]
+ name = "kuma-client"
+ description = "Rust wrapper for the Uptime Kuma Socket.IO API"
diff --git a/pkgs/by-name/au/autokuma/package.nix b/pkgs/by-name/au/autokuma/package.nix
new file mode 100644
index 000000000000..ec80cb3f2db3
--- /dev/null
+++ b/pkgs/by-name/au/autokuma/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "autokuma";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "BigBoot";
+    repo = "AutoKuma";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-o1W0ssR4cjzx9VWg3qS2RhJEe4y4Ez/Y+4yRgXs6q0Y=";
+  };
+
+  cargoHash = "sha256-nu37qOv34nZ4pkxX7mu4zoLJFZWw3QCPQDS7SMKhqVw=";
+
+  patches = [ ./no-doctest.patch ];
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  postInstall = ''
+    mv $out/bin/crdgen $out/bin/autokuma-crdgen
+  '';
+
+  meta = {
+    description = "Utility that automates the creation of Uptime Kuma monitors";
+    homepage = "https://github.com/BigBoot/AutoKuma";
+    mainProgram = "autokuma";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ hougo ];
+  };
+})
