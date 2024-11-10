From: "Giorgio Gallo" <giorgio.gallo@bitnic.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beszel-agent: init at 0.7.4
Date: Sun, 10 Nov 2024 12:09:38 +0000
Message-ID: <354978.patch.6bb1f1685061@nixpkgs.nixlore.dev>
In-Reply-To: <354978@nixpkgs.nixlore.dev>
References: <354978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354978/commits/6bb1f168506185ce3a230ae5a5b950d392921bcd
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beszel-agent/package.nix | 42 ++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/be/beszel-agent/package.nix

diff --git a/pkgs/by-name/be/beszel-agent/package.nix b/pkgs/by-name/be/beszel-agent/package.nix
new file mode 100644
index 000000000000..76eadc07422c
--- /dev/null
+++ b/pkgs/by-name/be/beszel-agent/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+
+  pname = "beszel-agent";
+  version = "0.7.4";
+
+  src = fetchFromGitHub {
+    owner = "henrygd";
+    repo = "beszel";
+    rev = "v${version}";
+    hash = "sha256-IXVDpi8mtlk01BKIpH3a9yUZg/2ZfDa/JrPIIcgzO+E=";
+  };
+
+  sourceRoot = "${src.name}/beszel";
+
+  vendorHash = "sha256-5+/xzgVVQiooXmbJ+8WCCgUJKTQwJECEUcYt7qoEEJs=";
+
+  ldflags = [ "-w -s" ];
+
+  subPackages = [ "cmd/agent" ];
+
+  postInstall = ''
+    mv $out/bin/agent $out/bin/${meta.mainProgram}
+  '';
+
+  meta = {
+    description = "Agent for the Beszel server monitoring system.";
+    mainProgram = "beszel-agent";
+    homepage = "https://github.com/henrygd/beszel";
+    changelog = "https://github.com/henrygd/beszel/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      bot-wxt1221
+      giorgiga
+    ];
+  };
+
+}
