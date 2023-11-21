From: "Shaolong Chen" <shaolong.chen@outlook.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gosimports: init at 0.3.8
Date: Tue, 21 Nov 2023 05:00:59 +0000
Message-ID: <268867.patch.ea8fa29ac107@nixpkgs.nixlore.dev>
In-Reply-To: <268867@nixpkgs.nixlore.dev>
References: <268867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268867/commits/ea8fa29ac107ae9ddf5bca428c43a2e4fb361bda
X-GitHub-Login: maolonglong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gosimports/package.nix | 34 ++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/go/gosimports/package.nix

diff --git a/pkgs/by-name/go/gosimports/package.nix b/pkgs/by-name/go/gosimports/package.nix
new file mode 100644
index 000000000000..c47446d1a7a6
--- /dev/null
+++ b/pkgs/by-name/go/gosimports/package.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "gosimports";
+  version = "0.3.8";
+
+  src = fetchFromGitHub {
+    owner = "rinchsan";
+    repo = "gosimports";
+    rev = "v${version}";
+    hash = "sha256-xM1CGW8UB+VHN+2Rm6cF/1bOBVDeUG+6kxUxUcvP7FM=";
+  };
+
+  vendorHash = "sha256-xR1YTwUcJcpe4NXH8sp9bNAWggvcvVJLztD49gQIdMU=";
+
+  subPackages = [ "cmd/gosimports" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/rinchsan/gosimports";
+    description = "Simpler goimports";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ maolonglong ];
+    mainProgram = "gosimports";
+  };
+}
