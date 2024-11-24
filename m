From: "fe2-Nyxar" <153492661+fe2-Nyxar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Create distant.nix
Date: Sun, 24 Nov 2024 02:58:59 +0000
Message-ID: <358606.patch.0cda2a5b0e2c@nixpkgs.nixlore.dev>
In-Reply-To: <358606@nixpkgs.nixlore.dev>
References: <358606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358606/commits/0cda2a5b0e2cc86ca6a61eaaebda3fea6980606d
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 add distant remote development tool
---
 distant.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 distant.nix

diff --git a/distant.nix b/distant.nix
new file mode 100644
index 000000000000..d0b70fdaa7dc
--- /dev/null
+++ b/distant.nix
@@ -0,0 +1,27 @@
+{ lib, fetchFromGitHub, rustPlatform, perl, pkg-config, openssl }:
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
+  nativeBuildInputs = [ pkg-config perl ];
+  buildInputs = [ openssl ];
+  doCheck = false;
+
+  meta = {
+    description = "Distant - A fast, secure remote development tool";
+    homepage = "https://github.com/chipsenkbeil/distant";
+    license = lib.licenses.mit;
+    maintainers = [ "chipsenkbeil" "westernwontons" ];
+  };
+}
+
+
