From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apery: init at 2.1.0-unstable-2024-06-23
Date: Fri, 25 Apr 2025 16:54:17 +0000
Message-ID: <401810.patch.6774047a3b39@nixpkgs.nixlore.dev>
In-Reply-To: <401810@nixpkgs.nixlore.dev>
References: <401810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401810/commits/6774047a3b39d8ffe4b4fde640c4bc201e62fbb2
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apery/package.nix | 56 +++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ap/apery/package.nix

diff --git a/pkgs/by-name/ap/apery/package.nix b/pkgs/by-name/ap/apery/package.nix
new file mode 100644
index 000000000000..0a6ea700290e
--- /dev/null
+++ b/pkgs/by-name/ap/apery/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "apery";
+  version = "2.1.0-unstable-2024-06-23";
+
+  src = fetchFromGitHub {
+    owner = "HiraokaTakuya";
+    # Successor of C++ implementation
+    # https://github.com/HiraokaTakuya/apery/blob/d14471fc879062bfabbd181eaa91e90c7cc28a71/Readme.txt#L3-L4
+    repo = "apery_rust";
+    rev = "8e64bc427bff033a38f1b60b9013ad2d62f88db7";
+    hash = "sha256-Y8IBZISutXNgbuc7/qhNoiwYDCP6M9ukhu48t3oZM18=";
+    # The submodule includes evaluation files for the installCheckPhase
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-xaQ83WKXKSAFRSKzaTFnM2lklGLCJG+i7wa8a+KNR/I=";
+
+  checkFlags = [
+    "--skip=movegen"
+  ];
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    usi_command='isready
+    go byoyomi 1000
+    wait'
+    usi_output="$("$out/bin/apery" <<< "$usi_command")"
+    [[ "$usi_output" == *'bestmove'* ]]
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+    branch = "master";
+  };
+
+  meta = {
+    description = "USI shogi engine";
+    homepage = "https://github.com/HiraokaTakuya/apery_rust";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      kachick
+    ];
+    mainProgram = "apery";
+  };
+}
