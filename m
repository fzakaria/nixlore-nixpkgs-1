From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-lovelace-modules.dirigera_platform: init at 2.6.4
Date: Tue, 22 Oct 2024 19:52:30 +0000
Message-ID: <350542.patch.097750eab077@nixpkgs.nixlore.dev>
In-Reply-To: <350542@nixpkgs.nixlore.dev>
References: <350542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350542/commits/097750eab077606b000f2c68d44225f488073cb8
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dirigera_platform/package.nix             | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/dirigera_platform/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/dirigera_platform/package.nix b/pkgs/servers/home-assistant/custom-components/dirigera_platform/package.nix
new file mode 100644
index 000000000000..b01a0dd8a89a
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/dirigera_platform/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  dirigera,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "sanjoyg";
+  domain = "dirigera_platform";
+  version = "2.6.4";
+
+  src = fetchFromGitHub {
+    owner = "sanjoyg";
+    repo = "dirigera_platform";
+    rev = version;
+    hash = "sha256-ftJUmJ5UWgm22YBfCIBAxRjG+niougw5ekrQNuSRgzI=";
+  };
+
+  propagatedBuildInputs = [
+    dirigera
+  ];
+
+  postPatch = ''
+    substituteInPlace custom_components/dirigera_platform/manifest.json \
+      --replace-fail "0.0.1" "${version}"
+  '';
+
+  meta = with lib; {
+    description = "Home-assistant integration for IKEA Dirigera hub";
+    homepage = "https://github.com/sanjoyg/dirigera_platform";
+    maintainers = with maintainers; [ rhoriguchi ];
+    license = licenses.mit;
+  };
+}
