From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] ssh3: init at 0.1.7
Date: Sat, 16 Dec 2023 11:33:20 +0000
Message-ID: <274704.patch.d6b48c952959@nixpkgs.nixlore.dev>
In-Reply-To: <274704@nixpkgs.nixlore.dev>
References: <274704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274704/commits/d6b48c9529594ca23d836a76ae0aa1399f132643
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/francoismichel/ssh3
---
 pkgs/by-name/ss/ssh3/package.nix | 33 ++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ss/ssh3/package.nix

diff --git a/pkgs/by-name/ss/ssh3/package.nix b/pkgs/by-name/ss/ssh3/package.nix
new file mode 100644
index 000000000000..672690b3ffb8
--- /dev/null
+++ b/pkgs/by-name/ss/ssh3/package.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, libxcrypt
+}:
+
+buildGoModule rec {
+  pname = "ssh3";
+  version = "0.1.7";
+
+  src = fetchFromGitHub {
+    owner = "francoismichel";
+    repo = "ssh3";
+    rev = "v${version}";
+    hash = "sha256-ZtQAJwGvNlJWUoDa6bS3AEdM3zbNMPQGdaIhR+yIonw=";
+  };
+
+  buildInputs = [
+    libxcrypt
+  ];
+
+  vendorHash = "sha256-VUNvb7m1nnH+mXUsnIKyPKJEVSMXBAaS4ihi5DZeFiI=";
+
+  ldflags = [ "-s" "-w" ];
+
+  meta = with lib; {
+    description = "Revisit of the SSH protocol using QUIC + TLS 1.3 and HTTP authorization";
+    homepage = "https://github.com/francoismichel/ssh3";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ raitobezarius ];
+    mainProgram = "ssh3";
+  };
+}
