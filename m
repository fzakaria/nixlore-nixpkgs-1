From: "Kiara Grouwstra" <kiara.grouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otree: init at 0.3.0
Date: Sat, 23 Nov 2024 11:16:30 +0000
Message-ID: <358397.patch.1c005b9bf455@nixpkgs.nixlore.dev>
In-Reply-To: <358397@nixpkgs.nixlore.dev>
References: <358397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358397/commits/1c005b9bf4555d5c9e0a18348753d87f52204af2
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otree/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ot/otree/package.nix

diff --git a/pkgs/by-name/ot/otree/package.nix b/pkgs/by-name/ot/otree/package.nix
new file mode 100644
index 000000000000..f7da368c0a71
--- /dev/null
+++ b/pkgs/by-name/ot/otree/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "otree";
+  version = "v0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "fioncat";
+    repo = "otree";
+    rev = version;
+    hash = "sha256-WvoiTu6erNI5Cb9PSoHgL6+coIGWLe46pJVXBZHOLTE=";
+  };
+
+  cargoHash = "sha256-2eFGTpI4yevcxtgtGH+AufMDqsuhOH9CiyXUpjtdTDE=";
+
+  meta = {
+    description = "Command line tool to view objects (json/yaml/toml) in TUI tree widget";
+    homepage = "https://github.com/fioncat/otree";
+    changelog = "https://github.com/fioncat/otree/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    mainProgram = "otree";
+    maintainers = with lib.maintainers; [
+      anas
+      kiara
+    ];
+  };
+}
