From: "aviac" <aviac@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bevy_cli: init at v0.1.0
Date: Sat, 08 Feb 2025 21:54:14 +0000
Message-ID: <380472.patch.2b4c20fd85a7@nixpkgs.nixlore.dev>
In-Reply-To: <380472@nixpkgs.nixlore.dev>
References: <380472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380472/commits/2b4c20fd85a7cb9d7203e24316b82b0990780e88
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bevy_cli/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/be/bevy_cli/package.nix

diff --git a/pkgs/by-name/be/bevy_cli/package.nix b/pkgs/by-name/be/bevy_cli/package.nix
new file mode 100644
index 000000000000..fb7e0a338fa0
--- /dev/null
+++ b/pkgs/by-name/be/bevy_cli/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+
+  pkg-config,
+  openssl,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "bevy_cli";
+  version = "v0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "TheBevyFlock";
+    repo = "bevy_cli";
+    rev = "lint-${version}";
+    hash = "sha256-WjsShx7zvJENo4xRKnb0dwjfzzcvKyjQamH98owdo3A=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-TNw2GsGgqYBMlbIniqerB8YnDyrv/kn9omR+N/4o0Bs=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  meta = {
+    description = "Utility and management tool for bevy projects";
+    homepage = "https://github.com/TheBevyFlock/bevy_cli";
+    license = with lib.licenses; [
+      asl20 # or
+      mit
+    ];
+    maintainers = with lib.maintainers; [
+      robwalt
+    ];
+    mainProgram = "bevy";
+    platforms = lib.platforms.all;
+  };
+}
