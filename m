From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gqmqtt: init at 0.2.0-alpha
Date: Sat, 30 Nov 2024 05:48:27 +0000
Message-ID: <360312.patch.96cd7a15b69c@nixpkgs.nixlore.dev>
In-Reply-To: <360312@nixpkgs.nixlore.dev>
References: <360312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360312/commits/96cd7a15b69ccd32be71a56eb1ae98c10e0b3b30
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gqmqtt: add updateScript
---
 pkgs/by-name/gq/gqmqtt/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/gq/gqmqtt/package.nix

diff --git a/pkgs/by-name/gq/gqmqtt/package.nix b/pkgs/by-name/gq/gqmqtt/package.nix
new file mode 100644
index 000000000000..55fb2c8d420c
--- /dev/null
+++ b/pkgs/by-name/gq/gqmqtt/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "gqmqtt";
+  version = "0.2.0-alpha";
+
+  src = fetchFromGitHub {
+    owner = "klumw";
+    repo = "gqmqtt";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-4FV2Z3eow69v/Z6sfVfJew/N8ceiXX+JtvLidmiysPk=";
+  };
+
+  vendorHash = "sha256-4kT3dswD+Zlgal/kt3jOclDKkrBNXOZqvSPXg79TqX0=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "GQ GMC-500+ USB serial to MQTT bridge";
+    homepage = "https://github.com/klumw/gqmqtt";
+    changelog = "https://github.com/klumw/gqmqtt/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "gqmqtt";
+  };
+}
