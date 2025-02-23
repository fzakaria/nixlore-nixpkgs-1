From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scaphandre: 0.5.0 -> 1.0.2
Date: Sun, 23 Feb 2025 09:28:28 +0000
Message-ID: <384467.patch.5c4dda492c36@nixpkgs.nixlore.dev>
In-Reply-To: <384467@nixpkgs.nixlore.dev>
References: <384467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384467/commits/5c4dda492c362c4a3e2138d22a1ec452319db05b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scaphandre/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/scaphandre/package.nix b/pkgs/by-name/sc/scaphandre/package.nix
index db1ee7c69255..083c1494d914 100644
--- a/pkgs/by-name/sc/scaphandre/package.nix
+++ b/pkgs/by-name/sc/scaphandre/package.nix
@@ -14,17 +14,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "scaphandre";
-  version = "0.5.0";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "hubblo-org";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-cXwgPYTgom4KrL/PH53Fk6ChtALuMYyJ/oTrUKHCrzE=";
+    hash = "sha256-I+cECdpLoIj4yuWXfirwHlcn0Hkm9NxPqo/EqFiBObw=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-fJxd/rwQN4Vc6behosZXOhgYNqlZ6O5BnVhzuLz2ILU=";
+  cargoHash = "sha256-OIoQ2r/T0ZglF1pe25ND8xe/BEWgP9JbWytJp4k7yyg=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage rec {
     runHook preCheck
 
     # Work around to pass test due to non existing path
-    # https://github.com/hubblo-org/scaphandre/blob/v0.5.0/src/sensors/powercap_rapl.rs#L29
+    # https://github.com/hubblo-org/scaphandre/blob/v1.0.2/src/sensors/powercap_rapl.rs#L29
     export SCAPHANDRE_POWERCAP_PATH="$(mktemp -d)/scaphandre"
 
     mkdir -p "$SCAPHANDRE_POWERCAP_PATH"
