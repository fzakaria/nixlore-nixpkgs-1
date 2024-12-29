From: "quartz" <weirdrock@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ficsit-cli: init at 0.6.0
Date: Sun, 29 Dec 2024 02:33:24 +0000
Message-ID: <368980.patch.dcf45820e972@nixpkgs.nixlore.dev>
In-Reply-To: <368980@nixpkgs.nixlore.dev>
References: <368980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368980/commits/dcf45820e97278ee72a20e0bcd5d69af99034525
X-GitHub-Login: weirdrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/ficsit-cli/package.nix | 38 ++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/fi/ficsit-cli/package.nix

diff --git a/pkgs/by-name/fi/ficsit-cli/package.nix b/pkgs/by-name/fi/ficsit-cli/package.nix
new file mode 100644
index 000000000000..1de0e4d7104f
--- /dev/null
+++ b/pkgs/by-name/fi/ficsit-cli/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "ficsit-cli";
+  version = "0.6.0";
+  commit = "5dc8bdbaf6e8d9b1bcd2895e389d9d072d454e15";
+
+  src = fetchFromGitHub {
+    owner = "satisfactorymodding";
+    repo = "ficsit-cli";
+    tag = "v${version}";
+    hash = "sha256-Zwidx0war3hos9NEmk9dEzPBgDGdUtWvZb7FIF5OZMA=";
+  };
+
+  ldflags = [
+    "-X=main.version=v${version}"
+    "-X=main.commit=${commit}"
+  ];
+
+  doCheck = false; # Tests make an api call, which always fails in the sandbox.
+
+  vendorHash = "sha256-vmA3jvxOLRYj5BmvWMhSEnCTEoe8BLm8lpm2kruIEv4=";
+
+  meta = {
+    description = "CLI tool for managing Satisfactory mods";
+    homepage = "https://github.com/satisfactorymodding/ficsit-cli";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      weirdrock
+      vilsol
+    ];
+    mainProgram = "ficsit-cli";
+  };
+}
