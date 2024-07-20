From: "AkechiShiro" <14914796+AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dehashed: init at 0-unstable-20-07-2024
Date: Sat, 20 Jul 2024 20:53:32 +0000
Message-ID: <328742.patch.62296ad9fa48@nixpkgs.nixlore.dev>
In-Reply-To: <328742@nixpkgs.nixlore.dev>
References: <328742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328742/commits/62296ad9fa484e9fc5c60ec9b5037c43fd0aea87
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dehashed/package.nix | 48 ++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/de/dehashed/package.nix

diff --git a/pkgs/by-name/de/dehashed/package.nix b/pkgs/by-name/de/dehashed/package.nix
new file mode 100644
index 000000000000..576283b7a70d
--- /dev/null
+++ b/pkgs/by-name/de/dehashed/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python,
+  python3Packages,
+  ...
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "dehashed";
+  version = "0-unstable-20-07-2024";
+  format = "other";
+
+  # This is a fork with the shebang
+  src = fetchFromGitHub {
+    owner = "akechishiro";
+    repo = "dehashed";
+    rev = "ad984ea960c533b6a74b077c3849b4fe3606e703";
+    hash = "sha256-JphkugkjgsLzw56udWGwWEe99iZK/X5fW9lcknyqxQU=";
+  };
+
+  doCheck = false;
+
+  propagatedBuildInputs = with python3Packages; [
+    beautifulsoup4
+    certifi
+    charset-normalizer
+    idna
+    fake-useragent
+    requests
+    soupsieve
+    urllib3
+  ];
+
+  installPhase = ''
+    install -Dm755 dehashed.py $out/bin/dehashed.py
+  '';
+
+  meta = with lib; {
+    description = "Python script to query dehashed API for leaked password/hashes";
+    mainProgram = "dehashed.py";
+    homepage = "https://github.com/akechishiro/dehashed";
+    changelog = "https://github.com/akechishiro/dehashed/${src.rev}";
+    license = licenses.unfree; # no license in original package
+    maintainers = with maintainers; [ akechishiro ];
+  };
+}
