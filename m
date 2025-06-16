From: =?utf-8?b?UMOpdGVyIEJvaG5lciAoeHp2Zik=?= <peter@bohner.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zerotier-systemd-manager: init at 0.4.0
Date: Mon, 16 Jun 2025 00:02:16 +0000
Message-ID: <417102.patch.18531dbee843@nixpkgs.nixlore.dev>
In-Reply-To: <417102@nixpkgs.nixlore.dev>
References: <417102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417102/commits/18531dbee8430b7cf31745dd28d1fb3d2e560ced
X-GitHub-Login: x-zvf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds the official tool from zerotier to generate
systemd-networkd `.network` files, which are required for DNS resolution
to work for zerotier FQDNs.
---
 .../ze/zerotier-systemd-manager/package.nix   | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ze/zerotier-systemd-manager/package.nix

diff --git a/pkgs/by-name/ze/zerotier-systemd-manager/package.nix b/pkgs/by-name/ze/zerotier-systemd-manager/package.nix
new file mode 100644
index 000000000000..440304d9e50c
--- /dev/null
+++ b/pkgs/by-name/ze/zerotier-systemd-manager/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "zerotier-systemd-manager";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "zerotier";
+    repo = "zerotier-systemd-manager";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-vq6AqrA9ryzLcLEsPD2KbBZhF5YjF48ErIWb8e3b9JI=";
+  };
+
+  vendorHash = "sha256-40e/FFzHbWo0+bZoHQWzM7D60VUEr+ipxc5Tl0X9E2A=";
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Get ZeroTier playing nice with systemd-networkd and resolvectl";
+    homepage = "https://github.com/zerotier/zerotier-systemd-manager";
+    license = lib.licenses.bsd3;
+    mainProgram = "zerotier-systemd-manager";
+    maintainers = with lib.maintainers; [
+      x-zvf
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
