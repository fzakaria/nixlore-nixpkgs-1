From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nezha-theme-admin: init at 1.1.3
Date: Wed, 11 Dec 2024 06:14:48 +0000
Message-ID: <364131.patch.3563f7a62eb2@nixpkgs.nixlore.dev>
In-Reply-To: <364131@nixpkgs.nixlore.dev>
References: <364131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364131/commits/3563f7a62eb2221aaf0e5324f34cd61cd7573e26
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nezha-theme-admin/package.nix | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ne/nezha-theme-admin/package.nix

diff --git a/pkgs/by-name/ne/nezha-theme-admin/package.nix b/pkgs/by-name/ne/nezha-theme-admin/package.nix
new file mode 100644
index 000000000000..f0456787af97
--- /dev/null
+++ b/pkgs/by-name/ne/nezha-theme-admin/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage rec {
+  pname = "nezha-theme-admin";
+  version = "1.1.3";
+
+  src = fetchFromGitHub {
+    owner = "nezhahq";
+    repo = "admin-frontend";
+    tag = "v${version}";
+    hash = "sha256-5+nH2OT8/urH+1fRuwwj1RSQQM1JlKJwjYxEfclq1h8=";
+  };
+
+  # TODO: Switch to the bun build function once available in nixpkgs
+  npmDepsHash = "sha256-kY86RpVjv6IU5BBodNbNAQqehP/Iv8DmzqvN7gw/vvs=";
+
+  npmPackFlags = [ "--ignore-scripts" ];
+
+  npmBuildScript = "build-ignore-error";
+
+  dontNpmInstall = true;
+  installPhase = ''
+    runHook preInstall
+
+    cp -r dist $out
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nezha monitoring admin frontend";
+    homepage = "https://github.com/nezhahq/admin-frontend";
+    changelog = "https://github.com/nezhahq/admin-frontend/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ moraxyc ];
+  };
+}
