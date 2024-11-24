From: "fe2-Nyxar" <153492661+fe2-Nyxar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] Create default.nix
Date: Sun, 24 Nov 2024 03:32:42 +0000
Message-ID: <358612.patch.acc26709dc76@nixpkgs.nixlore.dev>
In-Reply-To: <358612@nixpkgs.nixlore.dev>
References: <358612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358612/commits/acc26709dc76fc0568ee51555609432812178713
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 add distant remote development tool, used in also in libraries like distant.nvim
---
 pkgs/tools/networking/distant/default.nix | 38 +++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/tools/networking/distant/default.nix

diff --git a/pkgs/tools/networking/distant/default.nix b/pkgs/tools/networking/distant/default.nix
new file mode 100644
index 000000000000..457f9aa662cd
--- /dev/null
+++ b/pkgs/tools/networking/distant/default.nix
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
+    maintainers = [
+      "chipsenkbeil"
+      "westernwontons"
+    ];
+  };
+}
