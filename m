From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kvmarwaita: init at 0-unstable-2024-06-27
Date: Sun, 30 Jun 2024 02:26:55 +0000
Message-ID: <323513.patch.86b7511aa4d5@nixpkgs.nixlore.dev>
In-Reply-To: <323513@nixpkgs.nixlore.dev>
References: <323513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323513/commits/86b7511aa4d50707eff80f78d0a2a8383b190ca6
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kv/kvmarwaita/package.nix | 34 ++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/kv/kvmarwaita/package.nix

diff --git a/pkgs/by-name/kv/kvmarwaita/package.nix b/pkgs/by-name/kv/kvmarwaita/package.nix
new file mode 100644
index 000000000000..012fd17e04c0
--- /dev/null
+++ b/pkgs/by-name/kv/kvmarwaita/package.nix
@@ -0,0 +1,34 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, unstableGitUpdater
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "kvmarwaita";
+  version = "0-unstable-2024-06-27";
+
+  src = fetchFromGitHub {
+    owner = "darkomarko42";
+    repo = "KvMarwaita";
+    rev = "3e5f62b8e23bde87f04aae157a453e380d6c5460";
+    hash = "sha256-5hRqWQR1OZK7I5T8NV2D1i5yrifvWhHakgwGtdtQQPQ=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/Kvantum/KvMarwaita
+    cp -a Kv* $out/share/Kvantum/KvMarwaita/
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Marwaita theme for Kvantum";
+    homepage = "https://github.com/darkomarko42/KvMarwaita";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ romildo ];
+  };
+}
