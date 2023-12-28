From: "fleaz" <mail@felixbreidenstein.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neolink: init at unstable-2013-10-28
Date: Thu, 28 Dec 2023 21:45:47 +0000
Message-ID: <277421.patch.f4cfe41bf514@nixpkgs.nixlore.dev>
In-Reply-To: <277421@nixpkgs.nixlore.dev>
References: <277421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277421/commits/f4cfe41bf514264fb97d66a4c1d333167c7db386
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neolink/package.nix | 47 +++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ne/neolink/package.nix

diff --git a/pkgs/by-name/ne/neolink/package.nix b/pkgs/by-name/ne/neolink/package.nix
new file mode 100644
index 000000000000..321fab8368a5
--- /dev/null
+++ b/pkgs/by-name/ne/neolink/package.nix
@@ -0,0 +1,47 @@
+{ lib
+,fetchFromGitHub
+, rustPlatform
+, pkg-config
+, gst_all_1
+, openssl
+, protobuf
+}:
+
+rustPlatform.buildRustPackage rec {
+  version = "unstable-2013-10-28";
+  pname = "neolink";
+
+  src = fetchFromGitHub {
+    owner = "QuantumEntangledAndy";
+    repo = "neolink";
+    rev = "4a94a2ddb29bed207307eb2de744748190e8577f";
+    hash = "sha256-+yIjNcrd7TZx4eTc4u1SCDDmwXwGYUI90NPTtgkbXec=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    protobuf
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-rtsp-server
+  ];
+
+  # needed for internal protobuf c wrapper library
+  PROTOC = "${protobuf}/bin/protoc";
+  PROTOC_INCLUDE = "${protobuf}/include";
+
+  cargoHash = "sha256-Cea110RJc3q6J1lclFOvR1ETR0yvNeD5/S4PuxRLmvk=";
+
+  meta = with lib; {
+    homepage = "https://github.com/QuantumEntangledAndy/neolink";
+    description = " An RTSP bridge to Reolink IP cameras ";
+    license = lib.licenses.agpl3;
+    maintainers = with lib.maintainers; [ fleaz ];
+  };
+}
+
