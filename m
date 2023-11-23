From: "undefined" <i@undefined.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gatus: init at 5.7.0
Date: Thu, 23 Nov 2023 18:50:04 +0000
Message-ID: <269477.patch.45d8784ca06f@nixpkgs.nixlore.dev>
In-Reply-To: <269477@nixpkgs.nixlore.dev>
References: <269477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269477/commits/45d8784ca06f1b72e0c9eeee25a3f4703b01c4cb
X-GitHub-Login: undefined-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gatus/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ga/gatus/package.nix

diff --git a/pkgs/by-name/ga/gatus/package.nix b/pkgs/by-name/ga/gatus/package.nix
new file mode 100644
index 000000000000..bfd1f2c9685d
--- /dev/null
+++ b/pkgs/by-name/ga/gatus/package.nix
@@ -0,0 +1,26 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "gatus";
+  version = "5.7.0";
+
+  src = fetchFromGitHub {
+    owner = "TwiN";
+    repo = "gatus";
+    rev = "v${version}";
+    hash = "sha256-GG5p2sAIameGo6IFt3IBwFuLfVFRbfHjrQrG6Ei9odA=";
+  };
+
+  vendorHash = "sha256-VYHBqVFXX7fUuW2UqPOlbRDEfcysYvjSlfm0UJ2mMGM=";
+
+  subPackages = [ "." ];
+
+  meta = with lib;
+    {
+      description = "Automated developer-oriented status page";
+      homepage = "https://gatus.io";
+      license = licenses.asl20;
+      maintainers = with maintainers; [ undefined-moe ];
+      mainProgram = "gatus";
+    };
+}
