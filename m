From: "uncenter" <47499684+uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix-your-shell: move to pkgs/by-name, format with nixfmt-rfc-style
Date: Fri, 27 Sep 2024 01:08:43 +0000
Message-ID: <344766.patch.97ad77ba73da@nixpkgs.nixlore.dev>
In-Reply-To: <344766@nixpkgs.nixlore.dev>
References: <344766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344766/commits/97ad77ba73dada18fccc1cbd14a1fbc34952034a
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-your-shell/package.nix | 29 ++++++++++++++++++++++
 pkgs/shells/nix-your-shell/default.nix     | 28 ---------------------
 pkgs/top-level/all-packages.nix            |  2 --
 3 files changed, 29 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/by-name/ni/nix-your-shell/package.nix
 delete mode 100644 pkgs/shells/nix-your-shell/default.nix

diff --git a/pkgs/by-name/ni/nix-your-shell/package.nix b/pkgs/by-name/ni/nix-your-shell/package.nix
new file mode 100644
index 000000000000..8219533474ce
--- /dev/null
+++ b/pkgs/by-name/ni/nix-your-shell/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "nix-your-shell";
+  version = "1.4.6";
+
+  src = fetchFromGitHub {
+    owner = "MercuryTechnologies";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-FjGjLq/4qeZz9foA7pfz1hiXvsdmbnzB3BpiTESLE1c=";
+  };
+
+  cargoHash = "sha256-2NgN2/dr48ogkcjOq6UE4jDQBeewceWzdpRlXqi744s=";
+
+  meta = with lib; {
+    mainProgram = "nix-your-shell";
+    description = "`nix` and `nix-shell` wrapper for shells other than `bash`";
+    homepage = "https://github.com/MercuryTechnologies/nix-your-shell";
+    license = [ licenses.mit ];
+    maintainers = [ maintainers._9999years ];
+  };
+
+  passthru.updateScript = nix-update-script { };
+}
diff --git a/pkgs/shells/nix-your-shell/default.nix b/pkgs/shells/nix-your-shell/default.nix
deleted file mode 100644
index 58190591e989..000000000000
--- a/pkgs/shells/nix-your-shell/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, nix-update-script
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "nix-your-shell";
-  version = "1.4.6";
-
-  src = fetchFromGitHub {
-    owner = "MercuryTechnologies";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-FjGjLq/4qeZz9foA7pfz1hiXvsdmbnzB3BpiTESLE1c=";
-  };
-
-  cargoHash = "sha256-2NgN2/dr48ogkcjOq6UE4jDQBeewceWzdpRlXqi744s=";
-
-  meta = with lib; {
-    mainProgram = "nix-your-shell";
-    description = "`nix` and `nix-shell` wrapper for shells other than `bash`";
-    homepage = "https://github.com/MercuryTechnologies/nix-your-shell";
-    license = [ licenses.mit ];
-    maintainers = [ maintainers._9999years ];
-  };
-
-  passthru.updateScript = nix-update-script { };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 565fab148e84..b08744b6deeb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14315,8 +14315,6 @@ with pkgs;
 
   agdsn-zsh-config = callPackage ../shells/zsh/agdsn-zsh-config { };
 
-  nix-your-shell = callPackage ../shells/nix-your-shell { };
-
   bash = lowPrio (callPackage ../shells/bash/5.nix { });
   # WARNING: this attribute is used by nix-shell so it shouldn't be removed/renamed
   bashInteractive = callPackage ../shells/bash/5.nix {
