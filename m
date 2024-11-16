From: "Golbinex" <2061409-Golbinex@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.dreame-vacuum: init at 1.0.4
Date: Sat, 16 Nov 2024 14:43:16 +0000
Message-ID: <356473.patch.e251436f3637@nixpkgs.nixlore.dev>
In-Reply-To: <356473@nixpkgs.nixlore.dev>
References: <356473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356473/commits/e251436f3637a7a65aa518bd4674603e60cb4fe2
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dreame-vacuum/package.nix                 | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100755 pkgs/servers/home-assistant/custom-components/dreame-vacuum/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/dreame-vacuum/package.nix b/pkgs/servers/home-assistant/custom-components/dreame-vacuum/package.nix
new file mode 100755
index 000000000000..0731ec2e0b52
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/dreame-vacuum/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  python312Packages,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "Tasshack";
+  domain = "dreame_vacuum";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "dreame-vacuum";
+    rev = "v${version}";
+    hash = "sha256-LeKD2dIeC/TsOl3Q2TLFQy7RjzbRwYmvKUUm3JVsz8E=";
+  };
+
+  propagatedBuildInputs = with python312Packages; [
+    pillow
+    numpy
+    pybase64
+    requests
+    pycryptodome
+    python-miio
+    py-mini-racer
+    tzlocal
+    paho-mqtt
+  ];
+
+  meta = with lib; {
+    description = "Home Assistant integration for Dreame robot vacuums with map support";
+    homepage = "https://github.com/Tasshack/dreame-vacuum";
+    changelog = "https://github.com/Tasshack/dreame-vacuum/releases/tag/${version}";
+    maintainers = with maintainers; [ baksa ];
+    license = licenses.mit;
+  };
+}
