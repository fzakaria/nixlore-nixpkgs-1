From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rainfuck-cli: init at 1.0.0
Date: Sun, 21 Jan 2024 17:57:39 +0000
Message-ID: <282655.patch.12fb9ba041eb@nixpkgs.nixlore.dev>
In-Reply-To: <282655@nixpkgs.nixlore.dev>
References: <282655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282655/commits/12fb9ba041ebce588dc3f267ec0b96279f0f1a21
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/Oglo12/rainfuck-cli

Update pkgs/by-name/ra/rainfuck-cli/package.nix

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/by-name/ra/rainfuck-cli/package.nix | 26 ++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ra/rainfuck-cli/package.nix

diff --git a/pkgs/by-name/ra/rainfuck-cli/package.nix b/pkgs/by-name/ra/rainfuck-cli/package.nix
new file mode 100644
index 000000000000..3839f370b5da
--- /dev/null
+++ b/pkgs/by-name/ra/rainfuck-cli/package.nix
@@ -0,0 +1,26 @@
+{ lib
+, rustPlatform
+, fetchFromGitLab
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rainfuck-cli";
+  version = "1.0.0";
+
+  src = fetchFromGitLab {
+    owner = "Oglo12";
+    repo = "rainfuck-cli";
+    rev = "dc9a885ef7daa4e4a60133c6114e582378978a85";
+    hash = "sha256-hQ4xfwii6P3YphxQAwzY9wraNIiae9vyuLSEXq5xL6I=";
+  };
+
+  cargoHash = "sha256-n/ZWMEjSzyOBC9EVtGi9/13GnttCA5oqWlRcqan5gic=";
+
+  meta = with lib; {
+    description = "Run Brainfuck in the terminal";
+    homepage = "https://gitlab.com/Oglo12/rainfuck-cli";
+    license = licenses.mit;
+    maintainers = with maintainers; [ iogamaster ];
+    mainProgram = "rainfuck-cli";
+  };
+}
