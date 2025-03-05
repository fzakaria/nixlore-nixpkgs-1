From: "Arbel Arad" <arbel@spacetime.technology>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] age-plugin-sss: init at 0.2.5
Date: Wed, 05 Mar 2025 10:43:01 +0000
Message-ID: <387262.patch.96b18b09c26c@nixpkgs.nixlore.dev>
In-Reply-To: <387262@nixpkgs.nixlore.dev>
References: <387262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387262/commits/96b18b09c26c28a371e769d55cfb769cc4a3285e
X-GitHub-Login: Arbel-arad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove "with lib" and replace rev with tag
---
 pkgs/by-name/ag/age-plugin-sss/package.nix | 33 ++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ag/age-plugin-sss/package.nix

diff --git a/pkgs/by-name/ag/age-plugin-sss/package.nix b/pkgs/by-name/ag/age-plugin-sss/package.nix
new file mode 100644
index 000000000000..036b110ed493
--- /dev/null
+++ b/pkgs/by-name/ag/age-plugin-sss/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "age-plugin-sss";
+  version = "0.2.5";
+
+  src = fetchFromGitHub {
+    owner = "olastor";
+    repo = "age-plugin-sss";
+    tag = "v${version}";
+    hash = "sha256-4cLQRG4Al1C3x/D385kb/aYTlQqe/5bS9oMLJmHOJ1I=";
+  };
+
+  vendorHash = "sha256-HQavX6X2k/oABnHXAnOwHNkGpCTr539zRk0xwO8zS9o=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${version}"
+  ];
+
+  meta = {
+    description = "Age plugin to split keys and wrap them with different recipients using Shamir's Secret Sharing";
+    homepage = "https://github.com/olastor/age-plugin-sss/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ arbel-arad ];
+    mainProgram = "age-plugin-sss";
+  };
+}
