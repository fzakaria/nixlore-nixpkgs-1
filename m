From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] countryguess: init at 0-unstable-2025-03-04
Date: Wed, 05 Mar 2025 04:42:56 +0000
Message-ID: <387174.patch.b5377afcbb36@nixpkgs.nixlore.dev>
In-Reply-To: <387174@nixpkgs.nixlore.dev>
References: <387174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387174/commits/b5377afcbb36f81f0d90157d203fd6eb8627e1b8
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/co/countryguess/package.nix | 48 ++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/co/countryguess/package.nix

diff --git a/pkgs/by-name/co/countryguess/package.nix b/pkgs/by-name/co/countryguess/package.nix
new file mode 100644
index 000000000000..22cf4135f4db
--- /dev/null
+++ b/pkgs/by-name/co/countryguess/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  makeWrapper,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "countryguess";
+  version = "0-unstable-2025-03-04";
+  # upstream pyproject.toml is nonsense. Copied from another project
+  # without customizing it for this project.
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "swarbler";
+    repo = "countryguess";
+    rev = "28f45231bc3d8bedeb7d1b51d56ca1b56796ff8c";
+    hash = "sha256-S/fy94aRoVI2CvICrviQ2ZgVESWYLuREb5mwsfXL6Hc=";
+  };
+
+  dependencies = with python3Packages; [
+    art
+    colorama
+  ];
+
+  # upstream python file lacks shebang
+  postPatch = ''
+    echo '#!/usr/bin/env python3' | cat - countryguess.py > temp && mv temp countryguess.py
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm744 countryguess.py $out/bin/countryguess
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Guess the 193 U.N. recognised countries";
+    homepage = "https://github.com/swarbler/countryguess";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    mainProgram = "countryguess";
+  };
+}
