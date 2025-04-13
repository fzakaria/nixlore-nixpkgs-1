From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acme-dns: Migrate to by-name
Date: Sun, 13 Apr 2025 13:59:03 +0000
Message-ID: <398376.patch.8ce202df1cb2@nixpkgs.nixlore.dev>
In-Reply-To: <398376@nixpkgs.nixlore.dev>
References: <398376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398376/commits/8ce202df1cb2781fe929a386727c782a17810f4a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acme-dns/package.nix  | 48 +++++++++++++++++++++++++++
 pkgs/servers/dns/acme-dns/default.nix | 48 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 48 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/ac/acme-dns/package.nix
 delete mode 100644 pkgs/servers/dns/acme-dns/default.nix

diff --git a/pkgs/by-name/ac/acme-dns/package.nix b/pkgs/by-name/ac/acme-dns/package.nix
new file mode 100644
index 000000000000..bb840e282707
--- /dev/null
+++ b/pkgs/by-name/ac/acme-dns/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+  stdenv,
+}:
+
+buildGoModule rec {
+  pname = "acme-dns";
+  # Unstable version to allow building with toolchains later than EOL Go 1.22,
+  # see https://github.com/joohoi/acme-dns/issues/365
+  version = "1.1-unstable-2024-12-15";
+
+  src = fetchFromGitHub {
+    owner = "joohoi";
+    repo = "acme-dns";
+    rev = "b7a0a8a7bcef39f6158dd596fe716594a170d362";
+    hash = "sha256-UApFNcU6a6nzpwbIJv1LLmXVTGLzY0HQBlRATq2s9x8=";
+  };
+
+  # Fetching of goModules fails with 'go: updates to go.mod needed'
+  postPatch = ''
+    substituteInPlace go.mod \
+      --replace-fail 'go 1.22' 'go 1.22.0' \
+      --replace-fail 'toolchain go1.22.0' 'toolchain go1.24.1'
+  '';
+
+  vendorHash = "sha256-pKEOmMF1lvm/CU1n3ykh6YvtRNH/2i+0AvOJzq8eets=";
+
+  postInstall = ''
+    install -D -m0444 -t $out/lib/systemd/system ./acme-dns.service
+    substituteInPlace $out/lib/systemd/system/acme-dns.service --replace "/usr/local/bin/acme-dns" "$out/bin/acme-dns"
+  '';
+
+  passthru.tests = { inherit (nixosTests) acme-dns; };
+
+  meta = {
+    description = "Limited DNS server to handle ACME DNS challenges easily and securely";
+    homepage = "https://github.com/joohoi/acme-dns";
+    changelog = "https://github.com/joohoi/acme-dns/releases/tag/${src.rev}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ emilylange ];
+    mainProgram = "acme-dns";
+    # Tests time out on darwin.
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/servers/dns/acme-dns/default.nix b/pkgs/servers/dns/acme-dns/default.nix
deleted file mode 100644
index bb840e282707..000000000000
--- a/pkgs/servers/dns/acme-dns/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-  stdenv,
-}:
-
-buildGoModule rec {
-  pname = "acme-dns";
-  # Unstable version to allow building with toolchains later than EOL Go 1.22,
-  # see https://github.com/joohoi/acme-dns/issues/365
-  version = "1.1-unstable-2024-12-15";
-
-  src = fetchFromGitHub {
-    owner = "joohoi";
-    repo = "acme-dns";
-    rev = "b7a0a8a7bcef39f6158dd596fe716594a170d362";
-    hash = "sha256-UApFNcU6a6nzpwbIJv1LLmXVTGLzY0HQBlRATq2s9x8=";
-  };
-
-  # Fetching of goModules fails with 'go: updates to go.mod needed'
-  postPatch = ''
-    substituteInPlace go.mod \
-      --replace-fail 'go 1.22' 'go 1.22.0' \
-      --replace-fail 'toolchain go1.22.0' 'toolchain go1.24.1'
-  '';
-
-  vendorHash = "sha256-pKEOmMF1lvm/CU1n3ykh6YvtRNH/2i+0AvOJzq8eets=";
-
-  postInstall = ''
-    install -D -m0444 -t $out/lib/systemd/system ./acme-dns.service
-    substituteInPlace $out/lib/systemd/system/acme-dns.service --replace "/usr/local/bin/acme-dns" "$out/bin/acme-dns"
-  '';
-
-  passthru.tests = { inherit (nixosTests) acme-dns; };
-
-  meta = {
-    description = "Limited DNS server to handle ACME DNS challenges easily and securely";
-    homepage = "https://github.com/joohoi/acme-dns";
-    changelog = "https://github.com/joohoi/acme-dns/releases/tag/${src.rev}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ emilylange ];
-    mainProgram = "acme-dns";
-    # Tests time out on darwin.
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 69583de3f219..690245c2e4a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1027,8 +1027,6 @@ with pkgs;
   _7zz = darwin.apple_sdk_11_0.callPackage ../tools/archivers/7zz { };
   _7zz-rar = _7zz.override { enableUnfree = true; };
 
-  acme-dns = callPackage ../servers/dns/acme-dns/default.nix { };
-
   acquire = with python3Packages; toPythonApplication acquire;
 
   actdiag = with python3.pkgs; toPythonApplication actdiag;
