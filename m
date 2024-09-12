From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sgdboop: init at 1.2.8
Date: Thu, 12 Sep 2024 23:05:53 +0000
Message-ID: <341468.patch.2a4a651d79cf@nixpkgs.nixlore.dev>
In-Reply-To: <341468@nixpkgs.nixlore.dev>
References: <341468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341468/commits/2a4a651d79cf3dd21bc3c49f106d2066891ff587
X-GitHub-Login: Saturn745
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move to by-name and update license

Format

Co-authored-by: Saturn745 <gitcommits.8lvon@passinbox.com>

Apply suggested changes
---
 pkgs/by-name/sg/sgdboop/package.nix | 52 +++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/sg/sgdboop/package.nix

diff --git a/pkgs/by-name/sg/sgdboop/package.nix b/pkgs/by-name/sg/sgdboop/package.nix
new file mode 100644
index 000000000000..968030db04c9
--- /dev/null
+++ b/pkgs/by-name/sg/sgdboop/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  curl,
+  iup,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sgdboop";
+  version = "1.2.8";
+
+  src = fetchFromGitHub {
+    owner = "SteamGridDB";
+    repo = "SGDBoop";
+    rev = "v${version}";
+    hash = "sha256-bdSzTwObMEBe1pHTDwXeJ3GXmOwwFp4my7qTmifX218=";
+  };
+
+  makeFlags = [
+    # Makefile copies a bundled libiup.so, so put it somewhere it won't be found
+    "USER_LIB_PATH=ignored"
+
+    # The Flakepak install just copies things to /app - otherwise wants to do things with XDG
+    "FLATPAK_ID=fake"
+  ];
+
+  postPatch = ''
+    substituteInPlace "linux-release/com.steamgriddb.SGDBoop.desktop" \
+      --replace "Exec=" "Exec=$out/bin/"
+    substituteInPlace Makefile \
+      --replace "/app/" "$out/"
+  '';
+
+  postInstall = ''
+    rm -r "$out/share/metainfo"
+  '';
+
+  buildInputs = [
+    curl
+    iup
+  ];
+
+  meta = {
+    description = "A program used for applying custom artwork to Steam, using SteamGridDB";
+    homepage = "https://github.com/SteamGridDB/SGDBoop/";
+    license = lib.licenses.zlib;
+    maintainers = with lib.maintainers; [ saturn745 ];
+    mainProgram = "SGDBoop";
+    platforms = lib.platforms.linux;
+  };
+}
