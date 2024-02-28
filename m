From: "pkharvey" <kayharvey@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] b-em added
Date: Wed, 28 Feb 2024 03:25:59 +0000
Message-ID: <291988.patch.2996b7841503@nixpkgs.nixlore.dev>
In-Reply-To: <291988@nixpkgs.nixlore.dev>
References: <291988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291988/commits/2996b7841503c6e3846fc8ee338b86995fcb0485
X-GitHub-Login: pkharvey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/b-/b-em/package.nix | 49 ++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/b-/b-em/package.nix

diff --git a/pkgs/by-name/b-/b-em/package.nix b/pkgs/by-name/b-/b-em/package.nix
new file mode 100644
index 000000000000..8fdf103a1f6f
--- /dev/null
+++ b/pkgs/by-name/b-/b-em/package.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, allegro5
+, zlib
+, gtk3
+, wrapGAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "b-em";
+  version = "24f41ba";
+
+  src = fetchFromGitHub {
+    owner = "stardot";
+    repo = pname;
+    rev = version;
+    hash = "sha256-nY/ExG+gNWC1Yb/2EPDp0xRS6iJF6mgP0OCr1JaXkpk=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    allegro5
+    zlib
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"
+    )
+  '';
+
+  enableParallelBuilds = true;
+
+  meta = with lib; {
+    description = "An open source Acorn BBC Micro emulator";
+    homepage = "https://github.com/stardot/b-em";
+    changelog = "https://github.com/stardot/b-em/blob/${src.rev}/Changes.txt";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ pkharvey ];
+    mainProgram = "b-em";
+    platforms = [ "x86_64-linux" ];
+  };
+}
