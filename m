From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genzai: init at 1.0
Date: Tue, 26 Nov 2024 09:05:18 +0000
Message-ID: <359224.patch.b8c778b37bc1@nixpkgs.nixlore.dev>
In-Reply-To: <359224@nixpkgs.nixlore.dev>
References: <359224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359224/commits/b8c778b37bc16bad720b56084f060aa2126e6703
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Toolkit to help identify IoT related dashboards and scan them for
default passwords and vulnerabilities

https://github.com/umair9747/Genzai
---
 pkgs/by-name/ge/genzai/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ge/genzai/package.nix

diff --git a/pkgs/by-name/ge/genzai/package.nix b/pkgs/by-name/ge/genzai/package.nix
new file mode 100644
index 000000000000..d7477b783a1b
--- /dev/null
+++ b/pkgs/by-name/ge/genzai/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "genzai";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "umair9747";
+    repo = "Genzai";
+    rev = "refs/tags/${version}";
+    hash = "sha256-OTkHPzZcPOYZRzEKrJekrgKE/XfGUDL85RjznmrVZb8=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  postFixup = ''
+    install -vD *.json -t $out/share
+  '';
+
+  meta = {
+    description = "Toolkit to help identify IoT related dashboards and scan them for default passwords and vulnerabilities";
+    homepage = "https://github.com/umair9747/Genzai";
+    changelog = "https://github.com/umair9747/Genzai/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "genzai";
+  };
+}
