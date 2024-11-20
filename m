From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passepartui: init at unstable-2024-11-20
Date: Wed, 20 Nov 2024 17:26:22 +0000
Message-ID: <357607.patch.a230a1d54e7c@nixpkgs.nixlore.dev>
In-Reply-To: <357607@nixpkgs.nixlore.dev>
References: <357607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357607/commits/a230a1d54e7ccf5d2e3d99f2450525ff7755e447
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/pa/passepartui/package.nix | 35 +++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/pa/passepartui/package.nix

diff --git a/pkgs/by-name/pa/passepartui/package.nix b/pkgs/by-name/pa/passepartui/package.nix
new file mode 100644
index 000000000000..8ebe399aad07
--- /dev/null
+++ b/pkgs/by-name/pa/passepartui/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  pass,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "passepartui";
+  version = "unstable-2024-11-20";
+
+  src = fetchFromGitHub {
+    owner = "kardwen";
+    repo = "passepartui";
+    rev = "2819bad8f5376d3e084672da48ff4429dd53a456";
+    sha256 = "sha256-VM174bmEXdjC8nqZbq0t50l3AWWjgYd5huYo7SuxEPY=";
+  };
+
+  cargoHash = "sha256-ce/QwmVEdqh3qoWEtVD+xrbf+XdCOVT6U9pjA0IoLN8=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  propagatedBuildInputs = [ pass ];
+
+  meta = with lib; {
+    description = "A TUI for pass";
+    homepage = "https://github.com/kardwen/passepartui";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [
+      matthiasbeyer
+    ];
+    mainProgram = "passepartui";
+  };
+}
