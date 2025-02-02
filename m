From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conjure-tor: init at 0-unstable-2024-11-11
Date: Sun, 02 Feb 2025 11:16:05 +0000
Message-ID: <378785.patch.6e92d10ffbaf@nixpkgs.nixlore.dev>
In-Reply-To: <378785@nixpkgs.nixlore.dev>
References: <378785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378785/commits/6e92d10ffbaf227e9de594fb09d4f8769e4a14a0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fdc1faed2944c04a2ef39a3789738c5a53544ce1)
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
