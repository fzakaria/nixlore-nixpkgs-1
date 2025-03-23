From: "Andrew Field" <27866671+andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alterware-launcher: init at 0.11.2
Date: Sun, 23 Mar 2025 17:06:10 +0000
Message-ID: <392449.patch.4dcf0974507e@nixpkgs.nixlore.dev>
In-Reply-To: <392449@nixpkgs.nixlore.dev>
References: <392449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392449/commits/4dcf0974507e0aa5bec3ad1cb5c426f18431238d
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/al/alterware-launcher/package.nix | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/al/alterware-launcher/package.nix

diff --git a/pkgs/by-name/al/alterware-launcher/package.nix b/pkgs/by-name/al/alterware-launcher/package.nix
new file mode 100644
index 000000000000..5d7132d0fe13
--- /dev/null
+++ b/pkgs/by-name/al/alterware-launcher/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  perl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "alterware-launcher";
+  version = "0.11.2";
+
+  src = fetchFromGitHub {
+    owner = "alterware";
+    repo = "alterware-launcher";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DFIiVNYom3LvU9IFA9w9FvXwm9gqfACDs8KaFKQR9Qs=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-/2i6GyBTKLf2oNFkizaBUHcLcCPgsy3g0p31D6cO+xg=";
+
+  nativeBuildInputs = [ perl ];
+
+  meta = {
+    description = "Official launcher for AlterWare Call of Duty mods";
+    longDescription = "Our clients are designed to restore missing features that have been removed by the developers, as well as enhance the capabilities of the games";
+    homepage = "https://alterware.dev";
+    changelog = "https://github.com/alterware/alterware-launcher/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ andrewfield ];
+    mainProgram = "alterware-launcher";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
