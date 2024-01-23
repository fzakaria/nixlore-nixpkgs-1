From: "shard7" <sh7user@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuzzdb: init at 0-unstable-2020-02-26
Date: Tue, 23 Jan 2024 19:27:56 +0000
Message-ID: <283290.patch.06872dc0879d@nixpkgs.nixlore.dev>
In-Reply-To: <283290@nixpkgs.nixlore.dev>
References: <283290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283290/commits/06872dc0879d7567b2632e3389bf7b854c1cd9c8
X-GitHub-Login: shard77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/fu/fuzzdb/package.nix

Co-authored-by: D3vil0p3r <vozaanthony@gmail.com>
---
 pkgs/by-name/fu/fuzzdb/package.nix | 31 ++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/fu/fuzzdb/package.nix

diff --git a/pkgs/by-name/fu/fuzzdb/package.nix b/pkgs/by-name/fu/fuzzdb/package.nix
new file mode 100644
index 000000000000..290be8081f7f
--- /dev/null
+++ b/pkgs/by-name/fu/fuzzdb/package.nix
@@ -0,0 +1,31 @@
+{ lib
+, fetchFromGitHub
+, stdenvNoCC
+}:
+
+stdenvNoCC.mkDerivation  {
+  pname = "fuzzdb";
+  version = "0-unstable-2020-02-26";
+
+  src = fetchFromGitHub {
+    owner = "fuzzdb-project";
+    repo = "fuzzdb";
+    rev = "5656ab25dc6bb43bae32236fab775658a90d7380";
+    hash = "sha256-7AORrXi443+VK5lbgcjqW4QS7asbXu/dCKj8uCMC0PY=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/wordlists/fuzzdb
+    cp -a * $out/share/wordlists/fuzzdb
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A comprehensive collection of attack patterns and predictable resource names used for security testing and fuzzing application";
+    license = with lib.licenses; [ bsd3 ];
+    maintainers = with lib.maintainers; [ shard7 ];
+    platforms = lib.platforms.all;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+}
