From: "Spencer Heywood" <github@heywoodlh.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsmap: init at 0.36-unstable-2024-08-20
Date: Sun, 16 Jun 2024 19:48:59 +0000
Message-ID: <320346.patch.a10481869e41@nixpkgs.nixlore.dev>
In-Reply-To: <320346@nixpkgs.nixlore.dev>
References: <320346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320346/commits/a10481869e411b548fed3cf9782101f581a54d22
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsmap/package.nix | 43 ++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/dn/dnsmap/package.nix

diff --git a/pkgs/by-name/dn/dnsmap/package.nix b/pkgs/by-name/dn/dnsmap/package.nix
new file mode 100644
index 000000000000..1d72d26f2390
--- /dev/null
+++ b/pkgs/by-name/dn/dnsmap/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf,
+  automake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dnsmap";
+  tag = "0.36";
+  version = "${finalAttrs.tag}-unstable-2024-08-20";
+
+  src = fetchFromGitHub {
+    owner = "resurrecting-open-source-projects";
+    repo = "dnsmap";
+    rev = "b5b4b1a7764e141f2551584d9fad3a973951eafe";
+    hash = "sha256-RTZe0kb/Fq9kIdnHQO//OP+Uop2Z5r22Z7+rQdCFsl4=";
+  };
+
+  strictDeps = true;
+
+  preConfigure = ''
+    autoreconf -i
+  '';
+
+  configureFlags = [ "--prefix=$(out)" ];
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+  ];
+
+  meta = {
+    description = "Scan for subdomains using brute-force techniques";
+    homepage = "https://github.com/resurrecting-open-source-projects/dnsmap";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ heywoodlh ];
+    changelog = "https://github.com/resurrecting-open-source-projects/dnsmap/releases/tag/${finalAttrs.tag}";
+    mainProgram = "dnsmap";
+  };
+})
