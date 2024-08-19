From: "Andrey Donets" <donets.andre@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hola-proxy: init at 1.13.3
Date: Mon, 19 Aug 2024 15:34:46 +0000
Message-ID: <335843.patch.428610e91c1a@nixpkgs.nixlore.dev>
In-Reply-To: <335843@nixpkgs.nixlore.dev>
References: <335843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335843/commits/428610e91c1a13341a5a43d920cdfaacba017722
X-GitHub-Login: Ligthiago
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hola-proxy/package.nix | 32 ++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ho/hola-proxy/package.nix

diff --git a/pkgs/by-name/ho/hola-proxy/package.nix b/pkgs/by-name/ho/hola-proxy/package.nix
new file mode 100644
index 000000000000..62e0bba27007
--- /dev/null
+++ b/pkgs/by-name/ho/hola-proxy/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "hola-proxy";
+  version = "1.13.3";
+
+  src = fetchFromGitHub {
+    owner = "Snawoot";
+    repo = "hola-proxy";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-T4kXwseOspXtu6jMCytCqROwQP1XjKFT2ejfAA36HUY=";
+  };
+
+  vendorHash = "sha256-1mQzeopJzzXV4cCHu30QelCIz6NivOImpiCTpGnAtzY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Standalone client for proxies of Hola VPN";
+    homepage = "https://github.com/Snawoot/hola-proxy/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Ligthiago ];
+    mainProgram = "hola-proxy";
+  };
+}
