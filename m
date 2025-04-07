From: "Dlurak" <84224239+Dlurak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] habitctl: init at 0.3.2
Date: Mon, 07 Apr 2025 15:55:52 +0000
Message-ID: <396848.patch.d8835fb116fc@nixpkgs.nixlore.dev>
In-Reply-To: <396848@nixpkgs.nixlore.dev>
References: <396848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396848/commits/d8835fb116fc769d9a69ec7b603eeed9a5a2cfca
X-GitHub-Login: Dlurak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/habitctl/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ha/habitctl/package.nix

diff --git a/pkgs/by-name/ha/habitctl/package.nix b/pkgs/by-name/ha/habitctl/package.nix
new file mode 100644
index 000000000000..4eb5d5bb29fe
--- /dev/null
+++ b/pkgs/by-name/ha/habitctl/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage {
+  pname = "habitctl";
+  version = "0.3.2";
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-sqAI2d7oHlGGIC2ddZJfj8RzfHR+57OgCVDRHayghJ4=";
+  src = fetchFromGitHub {
+    owner = "blinry";
+    repo = "habitctl";
+    rev = "99ede345c1da717d936d0367f6dc9c8053d7e254";
+    hash = "sha256-O0wF5LkWCPdLO8sELtu1HAn1fD2GhV9ZR8jF69nkatM=";
+  };
+
+  meta = {
+    description = " Minimalist command line tool you can use to track and examine your habits";
+    mainProgram = "habitctl";
+    homepage = "https://github.com/blinry/habitctl";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ dlurak ];
+  };
+}
