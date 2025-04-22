From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.livekit-api: init at 1.0.2
Date: Tue, 22 Apr 2025 11:25:17 +0000
Message-ID: <400817.patch.018fd6276f6e@nixpkgs.nixlore.dev>
In-Reply-To: <400817@nixpkgs.nixlore.dev>
References: <400817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400817/commits/018fd6276f6e95bd789844ee31aba9ceef9fbfbc
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/livekit-api/default.nix    | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/livekit-api/default.nix

diff --git a/pkgs/development/python-modules/livekit-api/default.nix b/pkgs/development/python-modules/livekit-api/default.nix
new file mode 100644
index 000000000000..6a95357173bd
--- /dev/null
+++ b/pkgs/development/python-modules/livekit-api/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pyjwt,
+  aiohttp,
+  protobuf,
+  livekit-protocol,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "livekit-api";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "livekit";
+    repo = "python-sdks";
+    tag = "api-v${version}";
+    hash = "sha256-QFUCMqRshEid08IbNjyvJvJSVhYfVJRjvXjSTlNlzlU=";
+  };
+
+  pypaBuildFlags = [ "livekit-api" ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pyjwt
+    aiohttp
+    protobuf
+    livekit-protocol
+  ];
+
+  pythonRemoveDeps = [ "types-protobuf" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [ "livekit-api/tests" ];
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
index c9b49dbad48a..22e747e3494b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8007,6 +8007,8 @@ self: super: with self; {
 
   littleutils = callPackage ../development/python-modules/littleutils { };
 
+  livekit-api = callPackage ../development/python-modules/livekit-api { };
+
   livekit-protocol = callPackage ../development/python-modules/livekit-protocol { };
 
   livelossplot = callPackage ../development/python-modules/livelossplot { };
