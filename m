From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] conjure-tor: init at 0-unstable-2024-11-11
Date: Thu, 30 Jan 2025 22:45:11 +0000
Message-ID: <378144.patch.54ef091ebe1e@nixpkgs.nixlore.dev>
In-Reply-To: <378144@nixpkgs.nixlore.dev>
References: <378144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378144/commits/54ef091ebe1ea104aec6782dbaa436d496ce63ca
X-GitHub-Login: coat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conjure-tor/package.nix | 29 +++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/co/conjure-tor/package.nix

diff --git a/pkgs/by-name/co/conjure-tor/package.nix b/pkgs/by-name/co/conjure-tor/package.nix
new file mode 100644
index 000000000000..98794f2791c8
--- /dev/null
+++ b/pkgs/by-name/co/conjure-tor/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitLab,
+  nix-update-script,
+}:
+buildGoModule {
+  pname = "conjure-tor";
+  version = "0-unstable-2024-11-11";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.torproject.org";
+    owner = "tpo";
+    repo = "anti-censorship/pluggable-transports/conjure";
+    rev = "a773daab19928f37caf2ec4181f0da2e0d20d35a";
+    hash = "sha256-WC9QEgwhu7ynf2p8SXzMf8JNp6ZzF4S9Lk2SjUWj2lU=";
+  };
+
+  vendorHash = "sha256-vdcpNYa2gjacK0DMQ6VP9kX6f10JOHn8+Wr1Ql+lI7o=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://gitlab.torproject.org/tpo/anti-censorship/pluggable-transports/conjure";
+    description = "Refraction networking system that routes traffic to endpoints in an ISP's unused IP address space";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ mksafavi ];
+  };
+}
