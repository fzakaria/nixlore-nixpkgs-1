From: "eilvelia" <hi@eilvelia.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-sieve: init at 0.10
Date: Thu, 05 Dec 2024 02:10:54 +0000
Message-ID: <361940.patch.83ef6e599442@nixpkgs.nixlore.dev>
In-Reply-To: <361940@nixpkgs.nixlore.dev>
References: <361940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361940/commits/83ef6e599442dc91f5b63be1e1482ff4c55b56e6
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/check-sieve/package.nix | 64 +++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/ch/check-sieve/package.nix

diff --git a/pkgs/by-name/ch/check-sieve/package.nix b/pkgs/by-name/ch/check-sieve/package.nix
new file mode 100644
index 000000000000..626d10774ac1
--- /dev/null
+++ b/pkgs/by-name/ch/check-sieve/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bison,
+  diffutils,
+  flex,
+  python3,
+  nix-update-script,
+}:
+stdenv.mkDerivation rec {
+  pname = "check-sieve";
+  version = "0.10";
+
+  src = fetchFromGitHub {
+    owner = "dburkart";
+    repo = "check-sieve";
+    tag = "check-sieve-${version}";
+    hash = "sha256-UMtkiyRGX+/lL7a+c+iZHUJhg0nb4+puSPzM5W71F9o=";
+  };
+
+  nativeBuildInputs = [
+    bison
+    flex
+  ];
+
+  nativeCheckInputs = [
+    (python3.withPackages (p: [ p.setuptools ]))
+  ];
+
+  # https://github.com/dburkart/check-sieve/issues/67
+  # Remove after the next (>0.10) release
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=unused-result";
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 check-sieve -t $out/bin
+    runHook postInstall
+  '';
+
+  preCheck = ''
+    substituteInPlace test/AST/util.py \
+      --replace-fail "/usr/bin/diff" "${diffutils}/bin/diff"
+    # Disable flaky tests: https://github.com/dburkart/check-sieve/issues/68
+    # Remove after the next (>0.10) release
+    rm -rf test/{6785,7352}
+  '';
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=check-sieve-(.*)" ];
+  };
+
+  meta = {
+    description = "Syntax checker for mail sieves";
+    mainProgram = "check-sieve";
+    homepage = "https://github.com/dburkart/check-sieve";
+    changelog = "https://github.com/dburkart/check-sieve/blob/master/ChangeLog";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ eilvelia ];
+  };
+}
