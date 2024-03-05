From: "Nymana" <andre.nyman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] maunium-stickerpicker: init at master-2022-11-15
Date: Tue, 05 Mar 2024 15:06:33 +0000
Message-ID: <293520.patch.261a43b2f6ea@nixpkgs.nixlore.dev>
In-Reply-To: <293520@nixpkgs.nixlore.dev>
References: <293520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293520/commits/261a43b2f6ea3f54b9645ac52bd7bf00737898ad
X-GitHub-Login: hex3562
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/maunium-stickerpicker/default.nix | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/servers/maunium-stickerpicker/default.nix

diff --git a/pkgs/servers/maunium-stickerpicker/default.nix b/pkgs/servers/maunium-stickerpicker/default.nix
new file mode 100644
index 000000000000..6a126ca3d51f
--- /dev/null
+++ b/pkgs/servers/maunium-stickerpicker/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, fetchFromGitHub
+, python3
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "maunium-stickerpicker";
+  version = "master-2022-11-15";
+
+  src = fetchFromGitHub {
+    owner = "maunium";
+    repo = "stickerpicker";
+    rev = "f59406a47a6778cd402e656ffb64f667335f665a";
+    sha256 = "sha256-5Kbok9vJIlOti+ikpJXv2skdADhQQTjX5mVmBTM0wGU=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    python-magic
+    cryptg
+    telethon
+    pillow
+    yarl
+    aiohttp
+  ];
+
+  doCheck = false; # Upstream has no tests
+
+  postInstall = ''
+    cp -r web $out/web
+    cp packs/* $out/web/packs
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/maunium/stickerpicker";
+    description = "A fast and simple Matrix sticker picker widget. Tested on Element Web, Android & iOS.";
+    license = licenses.agpl3;
+    platforms = platforms.linux;
+  };
+}
+
