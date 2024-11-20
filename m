From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pop-hp-wallpapers: init at 0-unstable-2022-04-01
Date: Wed, 20 Nov 2024 23:33:48 +0000
Message-ID: <357710.patch.a3f30129b3a1@nixpkgs.nixlore.dev>
In-Reply-To: <357710@nixpkgs.nixlore.dev>
References: <357710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357710/commits/a3f30129b3a11d579c7747023e53f42d88853516
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pop-hp-wallpapers/package.nix | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/po/pop-hp-wallpapers/package.nix

diff --git a/pkgs/by-name/po/pop-hp-wallpapers/package.nix b/pkgs/by-name/po/pop-hp-wallpapers/package.nix
new file mode 100644
index 000000000000..d65efbda3442
--- /dev/null
+++ b/pkgs/by-name/po/pop-hp-wallpapers/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchpatch,
+  imagemagick,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "pop-hp-wallpapers";
+  version = "0-unstable-2022-04-01";
+
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = "hp-wallpapers";
+    rev = "df86078846b0a2a4e3e64f584aaf2a21be47a7eb";
+    forceFetchGit = true;
+    fetchLFS = true;
+    hash = "sha256-NGSvPC9GadqqqgGH9uDNAYuSwfagosmCAE6QmDtmdMw=";
+  };
+
+  nativeBuildInputs = [ imagemagick ];
+
+  makeFlags = [ "prefix=$(out)" ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Wallpapers for High-Performance System76 products";
+    homepage = "https://pop.system76.com/";
+    license = with lib.licenses; [ cc-by-sa-40 ];
+    maintainers = with lib.maintainers; [ pandapip1 ];
+    platforms = lib.platforms.all;
+  };
+}
