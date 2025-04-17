From: "Vincent Breitmoser" <look@my.amazin.horse>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postfix-tlspol: init at v1.8.8
Date: Thu, 17 Apr 2025 22:45:45 +0000
Message-ID: <399613.patch.01bea94f3c9a@nixpkgs.nixlore.dev>
In-Reply-To: <399613@nixpkgs.nixlore.dev>
References: <399613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399613/commits/01bea94f3c9a8adf7c35f9ad7509703aa10a1620
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postfix-tlspol/package.nix | 31 ++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/po/postfix-tlspol/package.nix

diff --git a/pkgs/by-name/po/postfix-tlspol/package.nix b/pkgs/by-name/po/postfix-tlspol/package.nix
new file mode 100644
index 000000000000..26d58f9e297a
--- /dev/null
+++ b/pkgs/by-name/po/postfix-tlspol/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "postfix-tlspol";
+  version = "1.8.8";
+
+  src = fetchFromGitHub {
+    owner = "Zuplu";
+    repo = "postfix-tlspol";
+    tag = "v${version}";
+    hash = "sha256-XEQ2SOITUPmqI/+R7/O9ST5m5lHJT5fcBoBQk7GoOZM=";
+  };
+
+  vendorHash = null;
+
+  # don't run tests, they perform checks via the network
+  doCheck = false;
+
+  ldflags = [ "-X main.Version=${version}" ];
+
+  meta = {
+    description = "Lightweight MTA-STS + DANE/TLSA resolver and TLS policy server for Postfix, prioritizing DANE.";
+    homepage = "https://github.com/Zuplu/postfix-tlspol";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ valodim ];
+  };
+}
