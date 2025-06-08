From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] rucio: init at 32.8.6
Date: Sun, 08 Jun 2025 03:16:30 +0000
Message-ID: <414903.patch.81e224022cc0@nixpkgs.nixlore.dev>
In-Reply-To: <414903@nixpkgs.nixlore.dev>
References: <414903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414903/commits/81e224022cc0f124b1d927487e4a853222cfdcb4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ff8ec41663b6e65609698e79f7575630a1435ae4)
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
index d50cbd1d4361..15f5f04378e3 100644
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
