From: "Arik Grahl" <a.grahl@syseleven.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ingress2gateway: init at 0.2.0
Date: Tue, 19 Mar 2024 00:08:38 +0000
Message-ID: <297056.patch.9c5d9dcf4580@nixpkgs.nixlore.dev>
In-Reply-To: <297056@nixpkgs.nixlore.dev>
References: <297056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297056/commits/9c5d9dcf458026fda32b6bee27414a2f8194ddac
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/ingress2gateway/package.nix | 28 +++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/in/ingress2gateway/package.nix

diff --git a/pkgs/by-name/in/ingress2gateway/package.nix b/pkgs/by-name/in/ingress2gateway/package.nix
new file mode 100644
index 000000000000..90e5a465921c
--- /dev/null
+++ b/pkgs/by-name/in/ingress2gateway/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "ingress2gateway";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "kubernetes-sigs";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-+ImMpO1qRkXYLy+MDloKSoDCmMmJSBorgDjzaeSCBdY=";
+  };
+
+  vendorHash = "sha256-IEU9cfYCkrQagxzJT6jPz2nRCz1BAaiGvkEPhNRQr4E=";
+
+  ldflags = [ "-s" "-w" ];
+
+  meta = with lib; {
+    description = "Convert Ingress resources to Gateway API resources ";
+    homepage = "https://github.com/kubernetes-sigs/ingress2gateway";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ arikgrahl ];
+    mainProgram = "ingress2gateway";
+  };
+}
