From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] rhsrvany: init at 1.1
Date: Wed, 09 Oct 2024 08:50:44 +0000
Message-ID: <347446.patch.efa9e003edd6@nixpkgs.nixlore.dev>
In-Reply-To: <347446@nixpkgs.nixlore.dev>
References: <347446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347446/commits/efa9e003edd62ab28bba03cc7c41e51c95813969
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rh/rhsrvany/package.nix | 30 ++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/rh/rhsrvany/package.nix

diff --git a/pkgs/by-name/rh/rhsrvany/package.nix b/pkgs/by-name/rh/rhsrvany/package.nix
new file mode 100644
index 000000000000..a5f548481102
--- /dev/null
+++ b/pkgs/by-name/rh/rhsrvany/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rhsrvany";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "rwmjones";
+    repo = "rhsrvany";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-eeEiAdm7NO5fFYKtHQbeBq4RhP8Xwgw2p2Wkm+n0EWM=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  meta = {
+    description = "Free equivalent of Windows \"srvany\" program for turning any Windows program or script into a service";
+    homepage = "https://github.com/rwmjones/rhsrvany";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ lukts30 ];
+    platforms = lib.platforms.windows;
+  };
+})
