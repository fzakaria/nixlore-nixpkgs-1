From: "wenjin" <hewenjin94@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rofi-network-manager: init at 2024-09-03
Date: Tue, 04 Feb 2025 12:27:14 +0000
Message-ID: <379331.patch.3e929a828365@nixpkgs.nixlore.dev>
In-Reply-To: <379331@nixpkgs.nixlore.dev>
References: <379331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379331/commits/3e929a82836569ca87af76bc9f2ef8459375d0a8
X-GitHub-Login: wenjinnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ro/rofi-network-manager/package.nix       | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ro/rofi-network-manager/package.nix

diff --git a/pkgs/by-name/ro/rofi-network-manager/package.nix b/pkgs/by-name/ro/rofi-network-manager/package.nix
new file mode 100644
index 000000000000..e8c05d2bd757
--- /dev/null
+++ b/pkgs/by-name/ro/rofi-network-manager/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  networkmanager,
+  libnotify,
+  coreutils,
+  gnused,
+  gawk,
+}:
+
+let
+  wrapperPath = lib.makeBinPath [
+    coreutils
+    libnotify
+    gnused
+    gawk
+    networkmanager
+  ];
+
+in
+stdenv.mkDerivation {
+  pname = "rofi-network-manager";
+  version = "0-unstable-2024-09-03";
+
+  src = fetchFromGitHub {
+    owner = "meowrch";
+    repo = "rofi-network-manager";
+    rev = "90302dd1c0ea2d460a3455a208c10dff524469cd";
+    sha256 = "sha256-D8/Lh5a5rAUOhCXbjmL65PFzgmj3uu2mwCtxakHTefM=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm 0755 network-manager.sh $out/bin/rofi-network-manager
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/rofi-network-manager \
+      --prefix PATH : "${wrapperPath}"
+  '';
+
+  meta = {
+    description = "Manage wifi and ethernet with rofi";
+    homepage = "https://github.com/meowrch/rofi-network-manager";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wenjinnn ];
+    mainProgram = "rofi-network-manager";
+    platforms = lib.platforms.linux;
+  };
+}
