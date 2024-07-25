From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/35] keycard-cli: move to by-name
Date: Thu, 25 Jul 2024 20:39:54 +0000
Message-ID: <329997.patch.caa12efaf425@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/caa12efaf425a4b5fd083daf96401e002e10869a
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keycard-cli/package.nix     | 29 +++++++++++++++++++++
 pkgs/tools/security/keycard-cli/default.nix | 29 ---------------------
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 29 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/ke/keycard-cli/package.nix
 delete mode 100644 pkgs/tools/security/keycard-cli/default.nix

diff --git a/pkgs/by-name/ke/keycard-cli/package.nix b/pkgs/by-name/ke/keycard-cli/package.nix
new file mode 100644
index 000000000000..017990084c56
--- /dev/null
+++ b/pkgs/by-name/ke/keycard-cli/package.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, buildGoModule, fetchFromGitHub, pkg-config, pcsclite }:
+
+buildGoModule rec {
+  pname = "keycard-cli";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "status-im";
+    repo = pname;
+    rev = version;
+    hash = "sha256-K2XxajprpPjfIs8rrnf2coIEQjPnir9/U0fTvqV2++g=";
+  };
+
+  vendorHash = "sha256-3XzWOiZF2WNs2pdumYN9bphvBKY+rrjuT+wWhB2pwT0=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ pcsclite ];
+
+  ldflags = [ "-s" "-w" "-X main.version=${version}" ];
+
+  meta = with lib; {
+    description = "Command line tool and shell to manage keycards";
+    mainProgram = "keycard-cli";
+    homepage = "https://keycard.status.im";
+    license = licenses.mpl20;
+    maintainers = [ maintainers.zimbatm ];
+    broken = stdenv.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/keycard-cli.x86_64-darwin
+  };
+}
diff --git a/pkgs/tools/security/keycard-cli/default.nix b/pkgs/tools/security/keycard-cli/default.nix
deleted file mode 100644
index 017990084c56..000000000000
--- a/pkgs/tools/security/keycard-cli/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, stdenv, buildGoModule, fetchFromGitHub, pkg-config, pcsclite }:
-
-buildGoModule rec {
-  pname = "keycard-cli";
-  version = "0.7.0";
-
-  src = fetchFromGitHub {
-    owner = "status-im";
-    repo = pname;
-    rev = version;
-    hash = "sha256-K2XxajprpPjfIs8rrnf2coIEQjPnir9/U0fTvqV2++g=";
-  };
-
-  vendorHash = "sha256-3XzWOiZF2WNs2pdumYN9bphvBKY+rrjuT+wWhB2pwT0=";
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ pcsclite ];
-
-  ldflags = [ "-s" "-w" "-X main.version=${version}" ];
-
-  meta = with lib; {
-    description = "Command line tool and shell to manage keycards";
-    mainProgram = "keycard-cli";
-    homepage = "https://keycard.status.im";
-    license = licenses.mpl20;
-    maintainers = [ maintainers.zimbatm ];
-    broken = stdenv.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/keycard-cli.x86_64-darwin
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 63a6b335b0a6..21d42b0dff17 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40132,8 +40132,6 @@ with pkgs;
 
   coz = callPackage ../development/tools/analysis/coz { };
 
-  keycard-cli = callPackage ../tools/security/keycard-cli { };
-
   sieveshell = with python3.pkgs; toPythonApplication managesieve;
 
   gortr = callPackage ../servers/gortr { };
