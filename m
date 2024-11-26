From: "fe2-Nyxar" <153492661+fe2-Nyxar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Create package.nix
Date: Tue, 26 Nov 2024 17:33:35 +0000
Message-ID: <359349.patch.e56741588337@nixpkgs.nixlore.dev>
In-Reply-To: <359349@nixpkgs.nixlore.dev>
References: <359349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359349/commits/e56741588337bbdb7e27f8df8b4b39b10a6fb2c8
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/distant/package.nix | 35 +++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/di/distant/package.nix

diff --git a/pkgs/by-name/di/distant/package.nix b/pkgs/by-name/di/distant/package.nix
new file mode 100644
index 000000000000..fea5853e5b0b
--- /dev/null
+++ b/pkgs/by-name/di/distant/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  perl,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "distant";
+  version = "0.20.0";
+
+  src = fetchFromGitHub {
+    owner = "chipsenkbeil";
+    repo = "distant";
+    rev = "v${version}";
+    hash = "sha256-DcnleJUAeYg3GSLZljC3gO9ihiFz04dzT/ddMnypr48=";
+  };
+
+  cargoHash = "sha256-7MNNdm4b9u5YNX04nBtKcrw+phUlpzIXo0tJVfcgb40=";
+  nativeBuildInputs = [
+    pkg-config
+    perl
+  ];
+  buildInputs = [ openssl ];
+  doCheck = false;
+
+  meta = {
+    description = "Fast, secure remote development tool";
+    homepage = "https://github.com/chipsenkbeil/distant";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fe2-Nyxar ];
+  };
+}
