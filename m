From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.livekit-protocol: init at 1.0.2
Date: Tue, 22 Apr 2025 11:25:16 +0000
Message-ID: <400817.patch.5ea7c0bd7cd3@nixpkgs.nixlore.dev>
In-Reply-To: <400817@nixpkgs.nixlore.dev>
References: <400817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400817/commits/5ea7c0bd7cd3944a0a075fa3b70c6a0077b78812
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../livekit-protocol/default.nix              | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/livekit-protocol/default.nix

diff --git a/pkgs/development/python-modules/livekit-protocol/default.nix b/pkgs/development/python-modules/livekit-protocol/default.nix
new file mode 100644
index 000000000000..14aa92d3e9d0
--- /dev/null
+++ b/pkgs/development/python-modules/livekit-protocol/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  protobuf,
+}:
+
+buildPythonPackage rec {
+  pname = "livekit-protocol";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "livekit";
+    repo = "python-sdks";
+    tag = "protocol-v${version}";
+    hash = "sha256-1La7XYTo9onQFNx84CwabPM6N6LXIn/7swH50hFQvB8=";
+  };
+
+  pypaBuildFlags = [ "livekit-protocol" ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    protobuf
+  ];
+
+  pythonRemoveDeps = [ "types-protobuf" ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [ "livekit" ];
+
+  meta = {
+    description = "LiveKit real-time and server SDKs for Python";
+    homepage = "https://github.com/livekit/python-sdks/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ebcfeff06115..c9b49dbad48a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8007,6 +8007,8 @@ self: super: with self; {
 
   littleutils = callPackage ../development/python-modules/littleutils { };
 
+  livekit-protocol = callPackage ../development/python-modules/livekit-protocol { };
+
   livelossplot = callPackage ../development/python-modules/livelossplot { };
 
   livereload = callPackage ../development/python-modules/livereload { };
