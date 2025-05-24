From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] rucio: init at 32.8.6
Date: Sat, 24 May 2025 02:30:47 +0000
Message-ID: <410379.patch.ff8ec41663b6@nixpkgs.nixlore.dev>
In-Reply-To: <410379@nixpkgs.nixlore.dev>
References: <410379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410379/commits/ff8ec41663b6e65609698e79f7575630a1435ae4
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rucio/package.nix | 5 +++++
 pkgs/top-level/all-packages.nix   | 6 ++++++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/by-name/ru/rucio/package.nix

diff --git a/pkgs/by-name/ru/rucio/package.nix b/pkgs/by-name/ru/rucio/package.nix
new file mode 100644
index 000000000000..c50e22324b5c
--- /dev/null
+++ b/pkgs/by-name/ru/rucio/package.nix
@@ -0,0 +1,5 @@
+{ python3Packages }:
+
+with python3Packages;
+
+toPythonApplication rucio
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 330e39efac2c..1915af7a1110 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4378,6 +4378,12 @@ with pkgs;
     pythonPackages = python3Packages;
   };
 
+  rucio = callPackage ../by-name/ru/rucio/package.nix {
+    # Pinned to python 3.12 while python313Packages.future does not evaluate and
+    # until https://github.com/CZ-NIC/pyoidc/issues/649 is resolved
+    python3Packages = python312Packages;
+  };
+
   rubocop = rubyPackages.rubocop;
 
   ruby-lsp = rubyPackages.ruby-lsp;
