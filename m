From: "Niko" <97130632+Nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-protocols: init at 0-unstable-2024-01-11
Date: Sun, 14 Jan 2024 21:59:23 +0000
Message-ID: <281025.patch.a42d93aa85eb@nixpkgs.nixlore.dev>
In-Reply-To: <281025@nixpkgs.nixlore.dev>
References: <281025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281025/commits/a42d93aa85eb79a644e9def0a70a4e969d06b8fe
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-protocols/package.nix | 28 ++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-protocols/package.nix

diff --git a/pkgs/by-name/co/cosmic-protocols/package.nix b/pkgs/by-name/co/cosmic-protocols/package.nix
new file mode 100644
index 000000000000..81c517b36998
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-protocols/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, fetchFromGitHub
+, stdenv
+, wayland-scanner
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cosmic-protocols";
+  version = "0-unstable-2024-01-11";
+
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = pname;
+    rev = "e65fa5e2bb47e51656221657049bd3f88ae9dae5";
+    hash = "sha256-vj7Wm1uJ5ULvGNEwKznNhujCZQiuntsWMyKQbIVaO/Q=";
+  };
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+  nativeBuildInputs = [ wayland-scanner ];
+
+  meta = with lib; {
+    homepage = "https://github.com/pop-os/cosmic-protocols";
+    description = "Addtional wayland-protocols used by the COSMIC desktop environment";
+    license = [ licenses.mit licenses.gpl3Only ];
+    maintainers = with maintainers; [ nyanbinary ];
+    platforms = platforms.linux;
+  };
+}
