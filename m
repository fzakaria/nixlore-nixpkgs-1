From: =?utf-8?q?Luukas_P=C3=B6rtfors?= <lajp@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] voikko-fi: init at 2.5
Date: Sat, 28 Jun 2025 12:36:29 +0000
Message-ID: <420749.patch.ad4549120b4a@nixpkgs.nixlore.dev>
In-Reply-To: <420749@nixpkgs.nixlore.dev>
References: <420749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420749/commits/ad4549120b4ab508a0c85fe771b3108fc9b807b4
X-GitHub-Login: lajp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/by-name/vo/voikko-fi/package.nix | 39 +++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/vo/voikko-fi/package.nix

diff --git a/pkgs/by-name/vo/voikko-fi/package.nix b/pkgs/by-name/vo/voikko-fi/package.nix
new file mode 100644
index 000000000000..c51ccaae5d83
--- /dev/null
+++ b/pkgs/by-name/vo/voikko-fi/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  python3,
+  foma,
+  libvoikko,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "voikko-fi";
+  version = "2.5";
+
+  src = fetchFromGitHub {
+    owner = "voikko";
+    repo = "corevoikko";
+    tag = "rel-voikko-fi-${finalAttrs.version}";
+    hash = "sha256-0MIQ54dCxyAfdgYWmmTVF+Yfa15K2sjJyP1JNxwHP2M=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/voikko-fi";
+
+  enableParallelBuilding = true;
+
+  installTargets = "vvfst-install DESTDIR=$(out)/share/voikko-fi";
+
+  nativeBuildInputs = [
+    python3
+    foma
+    libvoikko
+  ];
+
+  meta = {
+    homepage = "https://voikko.puimula.org";
+    description = "Description of Finnish morphology written for libvoikko";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ lajp ];
+    platforms = lib.platforms.unix;
+  };
+})
