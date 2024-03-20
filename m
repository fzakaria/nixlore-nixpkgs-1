From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scaphandre: 0.5.0 -> 1.0.0
Date: Wed, 20 Mar 2024 12:10:11 +0000
Message-ID: <297444.patch.fdca30f2f5ba@nixpkgs.nixlore.dev>
In-Reply-To: <297444@nixpkgs.nixlore.dev>
References: <297444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297444/commits/fdca30f2f5ba553ccc97344bf47fce0cd2d02a47
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/scaphandre/cargo-version.patch | 25 +++++++++++++++++++++
 pkgs/servers/scaphandre/default.nix         | 10 +++++----
 2 files changed, 31 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/servers/scaphandre/cargo-version.patch

diff --git a/pkgs/servers/scaphandre/cargo-version.patch b/pkgs/servers/scaphandre/cargo-version.patch
new file mode 100644
index 000000000000..23c38a57a1ed
--- /dev/null
+++ b/pkgs/servers/scaphandre/cargo-version.patch
@@ -0,0 +1,25 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index 94da456..b959d0c 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -1486,7 +1486,7 @@ checksum = "f91339c0467de62360649f8d3e185ca8de4224ff281f66000de5eb2a77a79041"
+ 
+ [[package]]
+ name = "scaphandre"
+-version = "0.5.0"
++version = "1.0.0"
+ dependencies = [
+  "chrono",
+  "clap",
+diff --git a/Cargo.toml b/Cargo.toml
+index 2074d40..76161b1 100644
+--- a/Cargo.toml
++++ b/Cargo.toml
+@@ -1,6 +1,6 @@
+ [package]
+ name = "scaphandre"
+-version = "0.5.0"
++version = "1.0.0"
+ authors = ["Benoit Petit <bpetit@hubblo.org>"]
+ edition = "2021"
+ license = "Apache-2.0"
diff --git a/pkgs/servers/scaphandre/default.nix b/pkgs/servers/scaphandre/default.nix
index 07aee5a715b3..0f2e0ee052c9 100644
--- a/pkgs/servers/scaphandre/default.nix
+++ b/pkgs/servers/scaphandre/default.nix
@@ -13,16 +13,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "scaphandre";
-  version = "0.5.0";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "hubblo-org";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-cXwgPYTgom4KrL/PH53Fk6ChtALuMYyJ/oTrUKHCrzE=";
+    hash = "sha256-Y3TZJJ6ypZGGIEApDqiID7xWOSFTVjNQeDSomR3v5gY=";
   };
 
-  cargoSha256 = "sha256-Vdkq9ShbHWepvIgHPjhKY+LmhjS+Pl84QelgEpen7Qs=";
+  cargoPatches = [ ./cargo-version.patch ];
+
+  cargoHash = "sha256-E8xNv6Krq60cKIpuS2wMzLe+d2oo0YW9smViyP29y7k=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
@@ -31,7 +33,7 @@ rustPlatform.buildRustPackage rec {
     runHook preCheck
 
     # Work around to pass test due to non existing path
-    # https://github.com/hubblo-org/scaphandre/blob/v0.5.0/src/sensors/powercap_rapl.rs#L29
+    # https://github.com/hubblo-org/scaphandre/blob/v1.0.0/src/sensors/powercap_rapl.rs#L34
     export SCAPHANDRE_POWERCAP_PATH="$(mktemp -d)/scaphandre"
 
     mkdir -p "$SCAPHANDRE_POWERCAP_PATH"
