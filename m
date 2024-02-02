From: "mrtnvgr" <root@unixis.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaper-sws-extension: init at 2.12.1
Date: Fri, 02 Feb 2024 16:19:18 +0000
Message-ID: <285832.patch.bca4b1c8ac75@nixpkgs.nixlore.dev>
In-Reply-To: <285832@nixpkgs.nixlore.dev>
References: <285832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285832/commits/bca4b1c8ac75d5a7acb6e46c90242dfbecfcf047
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../re/reaper-sws-extension/package.nix       | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/re/reaper-sws-extension/package.nix

diff --git a/pkgs/by-name/re/reaper-sws-extension/package.nix b/pkgs/by-name/re/reaper-sws-extension/package.nix
new file mode 100644
index 000000000000..dba74a61ec9f
--- /dev/null
+++ b/pkgs/by-name/re/reaper-sws-extension/package.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchFromGitHub, cmake, php, perl, git, pkg-config, gtk3 }:
+stdenv.mkDerivation rec {
+  pname = "reaper-sws-extension";
+  version = "2.12.1";
+
+  src = fetchFromGitHub {
+    owner = "reaper-oss";
+    repo = "sws";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-aqfyyeE0WM0RCawoC7+7DrAGjCc5qd29nizGAmhH7Nw=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake php perl git pkg-config ];
+  buildInputs = [ gtk3 ];
+  strictDeps = true;
+
+  meta = {
+    description = "A Reaper Plugin Extension";
+    longDescription = ''
+      The SWS / S&M extension is a collection of features that seamlessly integrate into REAPER, the Digital Audio Workstation (DAW) software by Cockos, Inc.
+      It is a collaborative and open source project.
+    '';
+    homepage = "https://www.sws-extension.org/";
+    maintainers = with lib.maintainers; [ mrtnvgr ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+  };
+}
