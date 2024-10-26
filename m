From: "airRnot1106" <yngw.rintaro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdlfmt: init at 0.0.3
Date: Sat, 26 Oct 2024 14:55:32 +0000
Message-ID: <351460.patch.3d916bdece85@nixpkgs.nixlore.dev>
In-Reply-To: <351460@nixpkgs.nixlore.dev>
References: <351460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351460/commits/3d916bdece85970722c306c6a449d94225b2ad54
X-GitHub-Login: airRnot1106
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kdlfmt/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/kd/kdlfmt/package.nix

diff --git a/pkgs/by-name/kd/kdlfmt/package.nix b/pkgs/by-name/kd/kdlfmt/package.nix
new file mode 100644
index 000000000000..a5b5d371072e
--- /dev/null
+++ b/pkgs/by-name/kd/kdlfmt/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "kdlfmt";
+  version = "0.0.3";
+
+  src = fetchFromGitHub {
+    owner = "hougesen";
+    repo = "kdlfmt";
+    rev = "v${version}";
+    hash = "sha256-qD1NYLHGmVRgV6pPXbvJ9NWDg/wVLWJY4hUsOLDlKh0=";
+  };
+
+  cargoHash = "sha256-7HSDz/JI5VuTdM/Hv+nq+ddpQg31Q1v7Ct5gz2PfdmE=";
+
+  meta = {
+    description = "Formatter for kdl documents";
+    homepage = "https://github.com/hougesen/kdlfmt.git";
+    changelog = "https://github.com/hougesen/kdlfmt/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ airrnot ];
+    mainProgram = "kdlfmt";
+  };
+}
