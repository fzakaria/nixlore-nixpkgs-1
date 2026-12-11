From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] enet6
Date: Fri, 11 Dec 2026 20:00:45 +0000
Message-ID: <600991.patch.0acd1e0f0d2b@nixpkgs.nixlore.dev>
In-Reply-To: <600991@nixpkgs.nixlore.dev>
References: <600991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600991/commits/0acd1e0f0d2b052b57cd862bcac77b9b9050e264
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/en/enet6/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/en/enet6/package.nix

diff --git a/pkgs/by-name/en/enet6/package.nix b/pkgs/by-name/en/enet6/package.nix
new file mode 100644
index 000000000000..c00434f4af93
--- /dev/null
+++ b/pkgs/by-name/en/enet6/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "enet6";
+  version = "6.1.4";
+
+  src = fetchFromGitHub {
+    owner = "SirLynix";
+    repo = "enet6";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TRoHn4oVuVuXIAwYZ6IR67hEItFqYFQsWEC0nW1aTX0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    homepage = "https://github.com/SirLynix/enet6";
+    description = "A fork of ENet (reliable UDP networking library) in order to add IPv6 support";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+})
