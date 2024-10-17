From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntpstat: init at 0.6
Date: Thu, 17 Oct 2024 04:13:37 +0000
Message-ID: <349196.patch.67147392357b@nixpkgs.nixlore.dev>
In-Reply-To: <349196@nixpkgs.nixlore.dev>
References: <349196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349196/commits/67147392357b3a61352ff9c04148f8df70baa367
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/nt/ntpstat/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/nt/ntpstat/package.nix

diff --git a/pkgs/by-name/nt/ntpstat/package.nix b/pkgs/by-name/nt/ntpstat/package.nix
new file mode 100644
index 000000000000..7293cf6925fa
--- /dev/null
+++ b/pkgs/by-name/nt/ntpstat/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "ntpstat";
+  version = "0.6";
+
+  src = fetchFromGitHub {
+    owner = "mlichvar";
+    repo = "ntpstat";
+    rev = "${finalAttrs.version}";
+    hash = "sha256-dw6Pi+aB7uK65H0HL7q1vYnM5Dp0D+kG+ZIaiv8VH5I=";
+  };
+
+  postPatch = ''
+    patchShebangs ntpstat
+  '';
+
+  makeFlags = [ "prefix=${placeholder "out"}" ];
+
+  meta = {
+    description = "Print the ntpd or chronyd synchronisation status";
+    homepage = "https://github.com/mlichvar/ntpstat";
+    license = lib.licenses.mit;
+    mainProgram = "nptstat";
+    maintainers = with lib.maintainers; [ hzeller ];
+    platforms = lib.platforms.all;
+  };
+})
