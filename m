From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hired: init at 0.14.3
Date: Wed, 19 Feb 2025 15:26:31 +0000
Message-ID: <383410.patch.1e0fbbfb86d6@nixpkgs.nixlore.dev>
In-Reply-To: <383410@nixpkgs.nixlore.dev>
References: <383410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383410/commits/1e0fbbfb86d62ee284ec1fb6de8454303db57b4f
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hired/package.nix | 49 +++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/hi/hired/package.nix

diff --git a/pkgs/by-name/hi/hired/package.nix b/pkgs/by-name/hi/hired/package.nix
new file mode 100644
index 000000000000..27130e655563
--- /dev/null
+++ b/pkgs/by-name/hi/hired/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  pkg-config,
+  oniguruma,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "hired";
+  version = "0.14.3";
+
+  src = fetchFromGitHub {
+    owner = "sidju";
+    repo = "hired";
+    tag = version;
+    hash = "sha256-A1iz34CSc6GWo6FvkGwIgUwMmYaIzwdCzZFACFSZ9qI=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-nWc3vcqYbJnjYLjKyZQBFR7tSaPaSu0+TvOIBAKKtnQ=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    oniguruma
+  ];
+
+  env = {
+    RUSTONIG_SYSTEM_LIBONIG = true;
+  };
+
+  enableParallelBuilding = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Modern take on ed, the standard Unix editor";
+    homepage = "https://github.com/sidju/hired";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ShamrockLee ];
+    mainProgram = "hired";
+  };
+}
