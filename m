From: "mads256h" <mail@madsmogensen.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ps3netsrv-go: init at 0.5.1
Date: Fri, 11 Dec 2026 11:45:27 +0000
Message-ID: <600748.patch.faeef6fe8025@nixpkgs.nixlore.dev>
In-Reply-To: <600748@nixpkgs.nixlore.dev>
References: <600748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600748/commits/faeef6fe8025122686d4477c0dde77c726420f90
X-GitHub-Login: mads256h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/ps3netsrv-go/package.nix | 35 ++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ps/ps3netsrv-go/package.nix

diff --git a/pkgs/by-name/ps/ps3netsrv-go/package.nix b/pkgs/by-name/ps/ps3netsrv-go/package.nix
new file mode 100644
index 000000000000..ede9590c83f5
--- /dev/null
+++ b/pkgs/by-name/ps/ps3netsrv-go/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  chdSupport ? true,
+  libchdr,
+}:
+buildGoModule (finalAttrs: {
+  pname = "ps3netsrv-go";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "xakep666";
+    repo = finalAttrs.pname;
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r5cv8Jdr1oBwo0TsXzTF6+kCVCvmOu2B98xzUiloBVY=";
+  };
+
+  vendorHash = "sha256-L3x6fnwmVoqXRleiC1P2pVAJYdRvWoGbp3PrqRyWHrw=";
+
+  subPackages = [ "cmd/ps3netsrv-go" ];
+
+  runtimeDependencies = lib.optional chdSupport libchdr;
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Alternative ps3netsrv implementation for installing games over network";
+    mainProgram = finalAttrs.pname;
+    homepage = "https://github.com/xakep666/${finalAttrs.pname}";
+    changelog = "https://github.com/xakep666/${finalAttrs.pname}/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+})
