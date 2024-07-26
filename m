From: =?utf-8?q?David_S=C3=A1nchez?= <davidslt+git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kontroll: init at 1.0.1
Date: Fri, 26 Jul 2024 23:54:26 +0000
Message-ID: <330295.patch.7a0b34fa71da@nixpkgs.nixlore.dev>
In-Reply-To: <330295@nixpkgs.nixlore.dev>
References: <330295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330295/commits/7a0b34fa71dabd645beeba4c9f16047ec5a74b4d
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kontroll/package.nix | 30 ++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ko/kontroll/package.nix

diff --git a/pkgs/by-name/ko/kontroll/package.nix b/pkgs/by-name/ko/kontroll/package.nix
new file mode 100644
index 000000000000..cb3a28733cf8
--- /dev/null
+++ b/pkgs/by-name/ko/kontroll/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  protobuf,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "kontroll";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "zsa";
+    repo = "kontroll";
+    rev = version;
+    hash = "sha256-k7Twbjl8umk3PeIv3ivCLdhZFgTTV8WdfIAoGAD/pEk=";
+  };
+
+  cargoHash = "sha256-931PmSvcXTjxdIQUCSxLwFnaHgRrFzA/v6yYTvkjNoQ=";
+
+  nativeBuildInputs = [ protobuf ];
+
+  meta = with lib; {
+    description = "Kontroll demonstates how to control the Keymapp API, making it easy to control your ZSA keyboard from the command line and scripts";
+    homepage = "https://github.com/zsa/kontroll";
+    license = licenses.mit;
+    maintainers = with maintainers; [ davsanchez ];
+    mainProgram = "kontroll";
+  };
+}
