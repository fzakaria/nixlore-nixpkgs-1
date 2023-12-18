From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terrapin-scanner: init at 1.0.2
Date: Mon, 18 Dec 2023 18:34:03 +0000
Message-ID: <275236.patch.c36662f080fb@nixpkgs.nixlore.dev>
In-Reply-To: <275236@nixpkgs.nixlore.dev>
References: <275236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275236/commits/c36662f080fb67da2789a878f3f0505f3c1be8cf
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terrapin-scanner/package.nix | 27 ++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/te/terrapin-scanner/package.nix

diff --git a/pkgs/by-name/te/terrapin-scanner/package.nix b/pkgs/by-name/te/terrapin-scanner/package.nix
new file mode 100644
index 000000000000..9ca093c2ca88
--- /dev/null
+++ b/pkgs/by-name/te/terrapin-scanner/package.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "terrapin-scanner";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "RUB-NDS";
+    repo = "Terrapin-Scanner";
+    rev = "v${version}";
+    hash = "sha256-fn5qtv6pOvk62K6C7ZQBNOU7JwwnNU0G9Ak19M1nB0A=";
+  };
+
+  vendorHash = null;
+
+  meta = {
+    description = "Simple vulnerability scanner for the Terrapin attack";
+    homepage = "https://github.com/RUB-NDS/Terrapin-Scanner";
+    changelog = "https://github.com/RUB-NDS/Terrapin-Scanner/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    mainProgram = "Terrapin-Scanner";
+    maintainers = with lib.maintainers; [ lesuisse ];
+  };
+}
