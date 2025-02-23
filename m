From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] atkinson-hyperlegible-mono: init at 2.001-unstable-2024-11-20
Date: Sun, 23 Feb 2025 03:58:27 +0000
Message-ID: <384429.patch.708f236f3bde@nixpkgs.nixlore.dev>
In-Reply-To: <384429@nixpkgs.nixlore.dev>
References: <384429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384429/commits/708f236f3bdec6ee2d344cd91a42cd09c6c27edd
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../at/atkinson-hyperlegible-mono/package.nix | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/at/atkinson-hyperlegible-mono/package.nix

diff --git a/pkgs/by-name/at/atkinson-hyperlegible-mono/package.nix b/pkgs/by-name/at/atkinson-hyperlegible-mono/package.nix
new file mode 100644
index 000000000000..ac492f1dee9f
--- /dev/null
+++ b/pkgs/by-name/at/atkinson-hyperlegible-mono/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "atkinson-hyperlegible-mono";
+  version = "2.001-unstable-2024-11-20";
+
+  src = fetchFromGitHub {
+    owner = "googlefonts";
+    repo = "atkinson-hyperlegible-next-mono";
+    rev = "154d50362016cc3e873eb21d242cd0772384c8f9";
+    hash = "sha256-V0zWbNYT3RGO9vjX+GHfO38ywMozcZVJkBZH+8G5sC0=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 -t $out/share/fonts/opentype fonts/otf/*
+    install -Dm644 -t $out/share/fonts/variable fonts/variable/*
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "New (2024) monospace sibling family to Atkinson Hyperlegible Next";
+    homepage = "https://www.brailleinstitute.org/freefont/";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ pancaek ];
+    platforms = lib.platforms.all;
+  };
+}
