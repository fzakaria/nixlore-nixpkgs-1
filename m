From: "Devin Droddy" <devin.droddy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] syspower: init at 0-unstable-2024-12-10
Date: Mon, 09 Dec 2024 20:46:14 +0000
Message-ID: <363716.patch.8d165bfeb596@nixpkgs.nixlore.dev>
In-Reply-To: <363716@nixpkgs.nixlore.dev>
References: <363716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363716/commits/8d165bfeb596dd3608f6c8b47cc8a24fe4d3ecc3
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syspower/package.nix | 45 ++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/sy/syspower/package.nix

diff --git a/pkgs/by-name/sy/syspower/package.nix b/pkgs/by-name/sy/syspower/package.nix
new file mode 100644
index 000000000000..977ef996c577
--- /dev/null
+++ b/pkgs/by-name/sy/syspower/package.nix
@@ -0,0 +1,45 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+  pkg-config,
+  gtkmm4,
+  gtk4-layer-shell,
+}:
+stdenv.mkDerivation {
+  pname = "syspower";
+  version = "0-unstable-2024-12-10";
+
+  src = fetchFromGitHub {
+    owner = "System64fumo";
+    repo = "syspower";
+    rev = "b205c3443daaee6c3454f23b93b78f42c10221a1";
+    hash = "sha256-kLaWIaMTRurY7a8Nn7C9ft/Zdvx35AiU7Db8n/NFy90=";
+  };
+
+  buildInputs = [
+    gtkmm4
+    gtk4-layer-shell
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  postFixup = ''
+    wrapProgram $out/bin/syspower --prefix LD_LIBRARY_PATH : $out/lib
+  '';
+
+  meta = {
+    description = "Simple power menu/shutdown screen for Hyprland";
+    homepage = "https://gihub.com/System64fumo/syspower";
+    license = lib.licenses.wtfpl;
+    maintainers = with lib.maintainers; [ justdeeevin ];
+    mainProgram = "syspower";
+    platforms = lib.platforms.linux;
+  };
+}
