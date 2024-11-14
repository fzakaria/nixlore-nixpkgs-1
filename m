From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnslink-std-go: init at 0.6.0
Date: Thu, 14 Nov 2024 13:12:54 +0000
Message-ID: <355907.patch.2741505c85eb@nixpkgs.nixlore.dev>
In-Reply-To: <355907@nixpkgs.nixlore.dev>
References: <355907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355907/commits/2741505c85eb996065325c39b34933f1cc2e71e7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnslink-std-go/package.nix | 26 ++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/dn/dnslink-std-go/package.nix

diff --git a/pkgs/by-name/dn/dnslink-std-go/package.nix b/pkgs/by-name/dn/dnslink-std-go/package.nix
new file mode 100644
index 000000000000..c061c74035a6
--- /dev/null
+++ b/pkgs/by-name/dn/dnslink-std-go/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "dnslink";
+  version = "0.6.0";
+  src = fetchFromGitHub {
+    owner = "dnslink-std";
+    repo = "go";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-aATnNDUogNS4jBoWxUAFYFMa2ZS0+th3XH+1KWqwfWQ=";
+  };
+  vendorHash = "sha256-RH55yfIO9jHLbjtEdUF5QpL5ILV5ctX2hBYBJWutmUA=";
+  doCheck = false; # Uses network, unsuprisingly.
+  meta = {
+    changelog = "https://github.com/dnslink-std/go/releases/tag/v${version}";
+    description = "Reference implementation for DNSLink in golang";
+    homepage = "https://dnslink.org/";
+    license = lib.licenses.mit;
+    mainProgram = "dnslink";
+    maintainers = with lib.maintainers; [ ehmry ];
+  };
+}
