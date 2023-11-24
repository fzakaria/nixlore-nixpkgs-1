From: "Jered Little" <jeredlittle1996@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] databricks-cli: init at v0.209.1
Date: Fri, 24 Nov 2023 13:00:55 +0000
Message-ID: <269630.patch.66fbbcbf9fd2@nixpkgs.nixlore.dev>
In-Reply-To: <269630@nixpkgs.nixlore.dev>
References: <269630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269630/commits/66fbbcbf9fd2b83e58150318fffe167966dce7d0
X-GitHub-Login: jl178
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/databricks-cli/package.nix | 53 ++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/da/databricks-cli/package.nix

diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
new file mode 100644
index 000000000000..4b104cbb0bc4
--- /dev/null
+++ b/pkgs/by-name/da/databricks-cli/package.nix
@@ -0,0 +1,53 @@
+{ lib
+, stdenv
+, fetchurl
+, unzip
+}:
+
+stdenv.mkDerivation rec {
+  pname = "databricks-cli";
+  version = "0.209.1";
+
+  src = {
+    x86_64-linux = fetchurl {
+      url = "https://github.com/databricks/cli/releases/download/v${version}/databricks_cli_${version}_linux_amd64.zip";
+      sha256 = "sha256-E69QpKsZxysc6duq3sz392qG/AtfvYEwzyvUgDWxkVE=";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://github.com/databricks/cli/releases/download/v${version}/databricks_cli_${version}_linux_arm64.zip";
+      sha256 = "sha256-UTPXMnrma66+lrXFKdfih5yJfAoQVBIHawzZ3yEdXOM=";
+    };
+    x86_64-darwin = fetchurl {
+      url = "https://github.com/databricks/cli/releases/download/v${version}/databricks_cli_${version}_darwin_amd64.zip";
+      sha256 = "sha256-GDoxPpfqsJShxtNeQ7uZTZw7sRlaNRES+sPribxNllI=";
+    };
+    aarch64-darwin = fetchurl {
+      url = "https://github.com/databricks/cli/releases/download/v${version}/databricks_cli_${version}_darwin_arm64.zip";
+      sha256 = "sha256-jyIoYTHJ/8lbBBVB5sUCCOdC7LCcTWywE5g3fOHa7XY=";
+    };
+  }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  nativeBuildInputs = [ unzip ];
+
+  unpackPhase = ''
+    unzip $src
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    $installPhase/databricks --version
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp databricks $out/bin/
+  '';
+
+  meta = with lib; {
+    description = "A command-line interface for Databricks";
+    homepage = "https://github.com/databricks/cli";
+    license = licenses.asl20;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ jl178 ];
+  };
+}
