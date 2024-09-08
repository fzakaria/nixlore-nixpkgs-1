From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kara: init at 0.7.1
Date: Sun, 08 Sep 2024 23:57:37 +0000
Message-ID: <340630.patch.918e8d7bbbc5@nixpkgs.nixlore.dev>
In-Reply-To: <340630@nixpkgs.nixlore.dev>
References: <340630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340630/commits/918e8d7bbbc56465f54e0b59eafc0150cf72d1bd
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kara/package.nix | 39 ++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ka/kara/package.nix

diff --git a/pkgs/by-name/ka/kara/package.nix b/pkgs/by-name/ka/kara/package.nix
new file mode 100644
index 000000000000..89789a0d891d
--- /dev/null
+++ b/pkgs/by-name/ka/kara/package.nix
@@ -0,0 +1,39 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  kdePackages,
+  ...
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kara";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "dhruv8sh";
+    repo = "kara";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-G+sLHcHnNuzIRE+6bvEeXaWYVdoqqxcp5kGF8ZhD/34=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/plasma/plasmoids/org.dhruv8sh.kara
+    cp metadata.json $out/share/plasma/plasmoids/org.dhruv8sh.kara
+    cp -r contents $out/share/plasma/plasmoids/org.dhruv8sh.kara
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "KDE Plasma Applet for use as a desktop/workspace pager";
+    homepage = "https://github.com/dhruv8sh/kara";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ HeitorAugustoLN ];
+    inherit (kdePackages.kwindowsystem.meta) platforms;
+  };
+})
