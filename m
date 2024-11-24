From: "fe2-Nyxar" <153492661+fe2-Nyxar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] distant: init at 0.20.0
Date: Sun, 24 Nov 2024 03:32:45 +0000
Message-ID: <358612.patch.94c8aa7e0706@nixpkgs.nixlore.dev>
In-Reply-To: <358612@nixpkgs.nixlore.dev>
References: <358612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358612/commits/94c8aa7e0706a93f10d99f4d2431ab74f3fb83d1
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add distant remote development tool, used in also in libraries like distant.nvim
---
 pkgs/by-name/di/distant/default.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/di/distant/default.nix

diff --git a/pkgs/by-name/di/distant/default.nix b/pkgs/by-name/di/distant/default.nix
new file mode 100644
index 000000000000..140dc62c68f3
--- /dev/null
+++ b/pkgs/by-name/di/distant/default.nix
@@ -0,0 +1,38 @@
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
+    repo = pname;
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
+    description = "Distant - A fast, secure remote development tool";
+    homepage = "https://github.com/chipsenkbeil/distant";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      chipsenkbeil
+      westernwontons
+    ];
+  };
+}
