From: "StayBlue" <blue@spook.rip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] argon: init at 2.0.21
Date: Fri, 25 Oct 2024 06:28:16 +0000
Message-ID: <351091.patch.7e78a8175508@nixpkgs.nixlore.dev>
In-Reply-To: <351091@nixpkgs.nixlore.dev>
References: <351091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351091/commits/7e78a8175508307cee39bd1c069378723b02d833
X-GitHub-Login: StayBlue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argon/package.nix | 45 +++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ar/argon/package.nix

diff --git a/pkgs/by-name/ar/argon/package.nix b/pkgs/by-name/ar/argon/package.nix
new file mode 100644
index 000000000000..46c6364dc70f
--- /dev/null
+++ b/pkgs/by-name/ar/argon/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  udev,
+  zstd,
+  stdenv,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "argon";
+  version = "2.0.21";
+
+  src = fetchFromGitHub {
+    owner = "argon-rbx";
+    repo = "argon";
+    rev = "refs/tags/${version}";
+    hash = "sha256-msKrPLB+38PU7LEw92xEqFy6JxwMjttBaobIOhU7eWw=";
+  };
+
+  cargoHash = "sha256-yXhEgZYtYhrSpwPbL+yi9gaLVVV8sBlF8m3ADUC4kLk=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs =
+    [
+      zstd
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      udev
+    ];
+
+  env = {
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  meta = {
+    description = "Full featured tool for Roblox development";
+    homepage = "https://github.com/argon-rbx/argon";
+    changelog = "https://github.com/argon-rbx/argon/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ StayBlue ];
+    mainProgram = "argon";
+  };
+}
