From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chd: init at 0-unstable-2022-02-01
Date: Thu, 27 Jun 2024 04:01:09 +0000
Message-ID: <322805.patch.0173d66fe222@nixpkgs.nixlore.dev>
In-Reply-To: <322805@nixpkgs.nixlore.dev>
References: <322805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322805/commits/0173d66fe22230a33cc321b1d7929b2276fdae3d
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chd/package.nix | 46 +++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ch/chd/package.nix

diff --git a/pkgs/by-name/ch/chd/package.nix b/pkgs/by-name/ch/chd/package.nix
new file mode 100644
index 000000000000..912edc193533
--- /dev/null
+++ b/pkgs/by-name/ch/chd/package.nix
@@ -0,0 +1,46 @@
+{
+  fetchFromSourcehut,
+  stdenv,
+  lib,
+  installShellFiles,
+}:
+
+stdenv.mkDerivation {
+  pname = "chd";
+  version = "0-unstable-2022-02-01";
+
+  src = fetchFromSourcehut {
+    owner = "~breadbox";
+    repo = "chd";
+    rev = "94c77dbb53fe816be890d9a830cca7fe79076988";
+    hash = "sha256-RxOMAF0JYMmpxIqpiIW7DLia7iUNJ7V8C2vji81N9U8=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postPatch = ''
+    # allow overriding compiler and flags
+    substituteInPlace Makefile \
+      --replace-fail '=' '?='
+  '';
+
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm555 chd -t $out/bin
+    installManPage chd.1
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Unicode-aware replacement for xxd/hexdump";
+    homepage = "https://www.muppetlabs.com/~breadbox/software/chd.html";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eclairevoyant ];
+    mainProgram = "chd";
+    platforms = lib.platforms.linux;
+  };
+}
