From: "YoshiRulz" <OSSYoshiRulz+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshamble: init at 0.3.9
Date: Sun, 02 Mar 2025 03:46:37 +0000
Message-ID: <386304.patch.e5bb833e0e3c@nixpkgs.nixlore.dev>
In-Reply-To: <386304@nixpkgs.nixlore.dev>
References: <386304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386304/commits/e5bb833e0e3cc88744579dda5b9d711b39c5ef56
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sshamble/package.nix | 39 ++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ss/sshamble/package.nix

diff --git a/pkgs/by-name/ss/sshamble/package.nix b/pkgs/by-name/ss/sshamble/package.nix
new file mode 100644
index 000000000000..b42a2989fa20
--- /dev/null
+++ b/pkgs/by-name/ss/sshamble/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "sshamble";
+  version = "0.3.9";
+
+  src = fetchFromGitHub {
+    owner = "runZeroInc";
+    repo = "sshamble";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-304OXnCBBPyK7txmnvrkOCu4cfTSSiTpZZh6vOUSufc=";
+  };
+
+  vendorHash = "sha256-uVef5OvCYCZvVfWMh0JTYIN5cokqslvQvYoWHHxtd5g=";
+
+  # Disabled because tests rely on network requests
+  disabledTests = [
+    "TestCacheBasics"
+  ];
+  checkFlags = [
+    "-skip=${lib.concatStringsSep "|" finalAttrs.disabledTests}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "SSH-protocol pentesting utility";
+    homepage = "https://github.com/runZeroInc/sshamble";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.YoshiRulz ];
+    mainProgram = "sshamble";
+  };
+})
