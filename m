From: "jfvillablanca" <31008330+jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] revolver: init at 0.2.3
Date: Sat, 28 Oct 2023 12:42:54 +0000
Message-ID: <263960.patch.0f9c39b8070a@nixpkgs.nixlore.dev>
In-Reply-To: <263960@nixpkgs.nixlore.dev>
References: <263960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263960/commits/0f9c39b8070a3ba8ae33b87d478012fff3a63f0a
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/revolver/default.nix | 38 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/tools/revolver/default.nix

diff --git a/pkgs/development/tools/revolver/default.nix b/pkgs/development/tools/revolver/default.nix
new file mode 100644
index 000000000000..b2ca38ae1d77
--- /dev/null
+++ b/pkgs/development/tools/revolver/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+
+let
+  pname = "revolver";
+  version = "0.2.3";
+in
+stdenv.mkDerivation {
+    inherit pname version;
+
+    src = fetchFromGitHub {
+      owner = "molovo";
+      repo = "revolver";
+      rev = "v${version}";
+      hash = "sha256-ACYoMERjn/uv906mffNF1qu2j08nktqQFgwrfXdZX4g=";
+    };
+
+    preInstall = "mkdir -p $out/bin";
+
+    installFlags = [ "PREFIX=$(out)" ];
+
+    installPhase = ''
+      runHook preInstall
+
+      cp revolver $out/bin/revolver
+
+      runHook postInstall
+    '';
+
+    meta = with lib; {
+      homepage = "https://github.com/molovo/revolver";
+      description = "A progress spinner for ZSH scripts";
+      license = licenses.mit;
+      maintainers = with maintainers; [ jfvillablanca ];
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 32606f11a506..17a97df32f5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -42098,4 +42098,6 @@ with pkgs;
   code-maat = callPackage ../development/tools/code-maat {};
 
   mdhtml = callPackage ../tools/text/mdhtml { };
+
+  revolver = callPackage ../development/tools/revolver { };
 }
