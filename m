From: "fe2-Nyxar" <153492661+fe2-Nyxar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] Delete pkgs/tools/networking/distant directory
Date: Sun, 24 Nov 2024 03:32:44 +0000
Message-ID: <358612.patch.e4203df5ada4@nixpkgs.nixlore.dev>
In-Reply-To: <358612@nixpkgs.nixlore.dev>
References: <358612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358612/commits/e4203df5ada42eae386c7b614228aa290b193a97
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/distant/default.nix | 38 -----------------------
 1 file changed, 38 deletions(-)
 delete mode 100644 pkgs/tools/networking/distant/default.nix

diff --git a/pkgs/tools/networking/distant/default.nix b/pkgs/tools/networking/distant/default.nix
deleted file mode 100644
index 457f9aa662cd..000000000000
--- a/pkgs/tools/networking/distant/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  perl,
-  pkg-config,
-  openssl,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "distant";
-  version = "0.20.0";
-
-  src = fetchFromGitHub {
-    owner = "chipsenkbeil";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-DcnleJUAeYg3GSLZljC3gO9ihiFz04dzT/ddMnypr48=";
-  };
-
-  cargoHash = "sha256-7MNNdm4b9u5YNX04nBtKcrw+phUlpzIXo0tJVfcgb40=";
-  nativeBuildInputs = [
-    pkg-config
-    perl
-  ];
-  buildInputs = [ openssl ];
-  doCheck = false;
-
-  meta = {
-    description = "Distant - A fast, secure remote development tool";
-    homepage = "https://github.com/chipsenkbeil/distant";
-    license = lib.licenses.mit;
-    maintainers = [
-      "chipsenkbeil"
-      "westernwontons"
-    ];
-  };
-}
