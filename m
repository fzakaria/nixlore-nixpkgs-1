From: "Marvin Preuss" <marvin@xsteadfastx.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tlsrouter: init at 0-unstable-2025-02-22
Date: Mon, 17 Mar 2025 09:42:15 +0000
Message-ID: <390619.patch.f9f3697e8dcc@nixpkgs.nixlore.dev>
In-Reply-To: <390619@nixpkgs.nixlore.dev>
References: <390619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390619/commits/f9f3697e8dcc4464a8759f63b27a616e009104f0
X-GitHub-Login: xsteadfastx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlsrouter/package.nix | 33 +++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/tl/tlsrouter/package.nix

diff --git a/pkgs/by-name/tl/tlsrouter/package.nix b/pkgs/by-name/tl/tlsrouter/package.nix
new file mode 100644
index 000000000000..f34982b2b571
--- /dev/null
+++ b/pkgs/by-name/tl/tlsrouter/package.nix
@@ -0,0 +1,33 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+}:
+
+buildGoModule {
+  pname = "tlsrouter";
+  version = "0-unstable-2025-02-22";
+
+  src = fetchFromGitHub {
+    owner = "inetaf";
+    repo = "tcpproxy";
+    rev = "c4b9df066048ad2ab5c32235362fa94444a24ebe";
+    hash = "sha256-N/kdZ1esDnEaboDLU/WjXftA0a2PcOFnxDfojSYXyNQ=";
+  };
+
+  vendorHash = "sha256-AFgBQsufrJhfMnbSAOyfgSK6StMix0zKvsRJJx4jmtY=";
+
+  subPackages = [ "cmd/tlsrouter" ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "TLSRouter is a TLS proxy that routes connections to backends based on the TLS SNI (Server Name Indication) of the TLS handshake.";
+    homepage = "https://github.com/inetaf/tcpproxy";
+    mainProgram = "tlsrouter";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.xsteadfastx ];
+    platforms = lib.platforms.unix;
+  };
+}
