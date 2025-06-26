From: "Sean Behan" <codebam@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pokemon-colorscripts: init at unstable-2025-06-25
Date: Thu, 26 Jun 2025 02:18:29 +0000
Message-ID: <420096.patch.50b161682b3a@nixpkgs.nixlore.dev>
In-Reply-To: <420096@nixpkgs.nixlore.dev>
References: <420096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420096/commits/50b161682b3a3aa23f682ad709f0abcd0f4ea275
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../po/pokemon-colorscripts/package.nix       | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/po/pokemon-colorscripts/package.nix

diff --git a/pkgs/by-name/po/pokemon-colorscripts/package.nix b/pkgs/by-name/po/pokemon-colorscripts/package.nix
new file mode 100644
index 000000000000..791eede2a987
--- /dev/null
+++ b/pkgs/by-name/po/pokemon-colorscripts/package.nix
@@ -0,0 +1,46 @@
+{
+  coreutils,
+  fetchFromGitLab,
+  lib,
+  python3,
+  stdenv,
+}:
+
+stdenv.mkDerivation {
+  pname = "pokemon-colorscripts";
+  version = "0-unstable-2025-06-25";
+
+  src = fetchFromGitLab {
+    owner = "phoneybadger";
+    repo = "pokemon-colorscripts";
+    rev = "5802ff67520be2ff6117a0abc78a08501f6252ad";
+    hash = "sha256-gKVmpHKt7S2XhSxLDzbIHTjJMoiIk69Fch202FZffqU=";
+  };
+
+  buildInputs = [
+    coreutils
+    python3
+  ];
+
+  preBuild = ''
+    substituteInPlace install.sh --replace-fail /usr/local $out
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt
+    mkdir -p $out/bin
+    ./install.sh
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "CLI utility to print out images of pokemon to terminal";
+    homepage = "https://gitlab.com/phoneybadger/pokemon-colorscripts";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.codebam ];
+    platforms = lib.platforms.unix;
+  };
+}
