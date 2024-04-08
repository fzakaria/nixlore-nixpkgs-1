From: "krovuxdev" <62192487+krovuxdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sss_code: init at 0.2.0
Date: Mon, 08 Apr 2024 05:15:47 +0000
Message-ID: <302495.patch.1cdf8509e6e7@nixpkgs.nixlore.dev>
In-Reply-To: <302495@nixpkgs.nixlore.dev>
References: <302495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302495/commits/1cdf8509e6e75fc60370d535b44d3a6f675443bf
X-GitHub-Login: krovuxdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sss_code: init at 0.2.0

sss_code: init at 0.2.0

sss_code: init at 0.2.0
---
 pkgs/by-name/ss/sss_code/package.nix | 51 ++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ss/sss_code/package.nix

diff --git a/pkgs/by-name/ss/sss_code/package.nix b/pkgs/by-name/ss/sss_code/package.nix
new file mode 100644
index 000000000000..5e0b35de75c5
--- /dev/null
+++ b/pkgs/by-name/ss/sss_code/package.nix
@@ -0,0 +1,51 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  fontconfig,
+  libiconv,
+  stdenv,
+  libxcb,
+  lib,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "sss_code";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "SergioRibera";
+    repo = "sss";
+    rev = "sss_code/v${version}";
+    hash = "sha256-AmJFAwHfG4R2iRz9zNeZsVFLptVy499ozQ7jgwnevOo=";
+  };
+
+  useFetchCargoVendor = true;
+
+  cargoHash = "sha256-qeDZgrGPSz+wXolZeVb2FFHjLzl1+vjzMN/3NCgaf/s=";
+
+  cargoBuildFlags = [
+    "-p"
+    "sss_code"
+  ];
+
+  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.buildPlatform.isDarwin [ libiconv ];
+
+  buildInputs = [
+    fontconfig
+    libxcb
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Libraries and tools for building screenshots in a high-performance image format";
+    mainProgram = "sss_code";
+    homepage = "https://github.com/SergioRibera/sss";
+    license = with licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with maintainers; [ krovuxdev ];
+  };
+}
