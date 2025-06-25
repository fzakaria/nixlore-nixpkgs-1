From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdrhistogram_c: init at 0.11.8
Date: Wed, 25 Jun 2025 10:03:59 +0000
Message-ID: <419828.patch.7db47b0fffc1@nixpkgs.nixlore.dev>
In-Reply-To: <419828@nixpkgs.nixlore.dev>
References: <419828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419828/commits/7db47b0fffc12d14369d026be49d2a555be90ebd
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdrhistogram_c/package.nix | 32 ++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/hd/hdrhistogram_c/package.nix

diff --git a/pkgs/by-name/hd/hdrhistogram_c/package.nix b/pkgs/by-name/hd/hdrhistogram_c/package.nix
new file mode 100644
index 000000000000..f1d128e6a1f6
--- /dev/null
+++ b/pkgs/by-name/hd/hdrhistogram_c/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hdrhistogram_c";
+  version = "0.11.8";
+
+  src = fetchFromGitHub {
+    owner = "HdrHistogram";
+    repo = "HdrHistogram_c";
+    tag = finalAttrs.version;
+    hash = "sha256-TFlrC4bgK8o5KRZcLMlYU5EO9Oqaqe08PjJgmsUl51M=";
+  };
+
+  buildInputs = [ zlib ];
+  nativeBuildInputs = [ cmake ];
+
+  doCheck = true;
+
+  meta = {
+    description = "C port or High Dynamic Range (HDR) Histogram";
+    homepage = "https://github.com/HdrHistogram/HdrHistogram_c";
+    changelog = "https://github.com/HdrHistogram/HdrHistogram_c/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.publicDomain;
+    maintainers = with lib.maintainers; [ jherland ];
+  };
+})
