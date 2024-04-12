From: "nat-418" <93013864+nat-418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minipicolisp: init at 2024-04-12
Date: Fri, 12 Apr 2024 20:12:50 +0000
Message-ID: <303703.patch.386c6e3ff1c9@nixpkgs.nixlore.dev>
In-Reply-To: <303703@nixpkgs.nixlore.dev>
References: <303703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303703/commits/386c6e3ff1c905f4247b07c910fe6f819213486a
X-GitHub-Login: nat-418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/minipicolisp/default.nix     | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/development/interpreters/minipicolisp/default.nix

diff --git a/pkgs/development/interpreters/minipicolisp/default.nix b/pkgs/development/interpreters/minipicolisp/default.nix
new file mode 100644
index 000000000000..e2271b84470d
--- /dev/null
+++ b/pkgs/development/interpreters/minipicolisp/default.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, gcc, gnumake, fetchgit }:
+
+let
+  crazyStr = (lib.strings.escapeShellArg "\${0%/*}");
+in
+
+stdenv.mkDerivation rec {
+  pname = "MiniPicoLisp";
+  version = "2024-04-12";
+   src = fetchgit {
+    url = "https://github.com/nat-418/MiniPicoLisp";
+    rev = version;
+    sha256 = "sha256-6uqXPgF43cj/RfN5ti7PoAwUZUUCnN+Z3A53+ANTPc8=";
+  };
+
+  nativeBuildInputs = [ gcc gnumake ];
+
+  buildPhase = ''
+    rm *.nix
+    cd src
+    make
+    cd ..
+  '';
+
+  installPhase = ''
+    mkdir -p "$out"
+    cp -r . "$out"
+    ln -s "$out/mpil" "$out/bin/mpil"
+    substituteInPlace $out/bin/mpil --replace ${crazyStr} $out
+  '';
+
+  meta = with lib; {
+    description = ''An embeddable, "pure" PicoLisp interpreter.'';
+    homepage = "https://www.picolisp.com/wiki/?embedded";
+    license = licenses.mit;
+    maintainers = with maintainers; [ nat-418 ];
+    platforms = platforms.all;
+  };
+}
+
