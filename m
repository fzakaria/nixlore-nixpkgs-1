From: "MikeHorn-git" <MikeHornProton@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sandsifter: init at 1.0.0-unstable-2024-12-13
Date: Fri, 30 May 2025 13:01:03 +0000
Message-ID: <412335.patch.4289fea85ec9@nixpkgs.nixlore.dev>
In-Reply-To: <412335@nixpkgs.nixlore.dev>
References: <412335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412335/commits/4289fea85ec97360acffd7f3fedc86a9a70b074f
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sandsifter/package.nix | 64 ++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/sa/sandsifter/package.nix

diff --git a/pkgs/by-name/sa/sandsifter/package.nix b/pkgs/by-name/sa/sandsifter/package.nix
new file mode 100644
index 000000000000..16d1310e787b
--- /dev/null
+++ b/pkgs/by-name/sa/sandsifter/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  capstone,
+  python3,
+}:
+
+let
+  pythonEnv = python3.withPackages (ps: with ps; [ ps.capstone ]);
+in
+
+stdenv.mkDerivation {
+  pname = "sandsifter";
+  version = "1.0.0-unstable-2024-12-13";
+
+  src = fetchFromGitHub {
+    owner = "jakiki6";
+    repo = "sandsifter";
+    rev = "2dcaf26282a1fa451006d6aaebb9a657a5bce8e8";
+    hash = "sha256-7cREZMXR4m7F2u+6ADwjP4GEADu6oYQISgHl/N5UtMs=";
+  };
+
+  nativeBuildInputs = [
+    capstone
+    pythonEnv
+  ];
+
+  env.NIX_HARDENING_ENABLE = "format stackprotector strictoverflow";
+
+  buildPhase = ''
+    runHook preBuild
+
+    $CC -Wall -O0 -no-pie -pthread -o injector injector.c -lcapstone
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -Dm755 injector $out/opt/sandsifter/bin/injector
+    install -Dm755 sifter.py $out/opt/sandsifter/bin/sifter.py
+    install -Dm755 summarize.py $out/opt/sandsifter/bin/summarize.py
+    ln -s $out/opt/sandsifter/bin/injector $out/bin/injector
+    substituteInPlace $out/opt/sandsifter/bin/sifter.py \
+      --replace-fail "#!/usr/bin/python3" "#!${lib.getExe pythonEnv}" \
+      --replace-fail 'INJECTOR = "./injector"' "INJECTOR = \"$out/bin/injector\""
+    substituteInPlace $out/opt/sandsifter/bin/summarize.py \
+      --replace-fail "#!/usr/bin/python3" "#!${lib.getExe pythonEnv}"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "x86 processor fuzzer";
+    homepage = "https://github.com/jakiki6/sandsifter";
+    license = lib.licenses.bsd3;
+    platforms = with lib.platforms; [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ mikehorn ];
+    mainProgram = "sifter.py";
+  };
+}
