From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-your-shell: Move to pkgs/by-name
Date: Mon, 15 Apr 2024 21:42:52 +0000
Message-ID: <304379.patch.2266c24d81d5@nixpkgs.nixlore.dev>
In-Reply-To: <304379@nixpkgs.nixlore.dev>
References: <304379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304379/commits/2266c24d81d56f2875f487c3a1741bdfd4c32377
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-your-shell/package.nix | 28 ++++++++++++++++++++++
 pkgs/shells/nix-your-shell/default.nix     | 28 ----------------------
 2 files changed, 28 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/ni/nix-your-shell/package.nix
 delete mode 100644 pkgs/shells/nix-your-shell/default.nix

diff --git a/pkgs/by-name/ni/nix-your-shell/package.nix b/pkgs/by-name/ni/nix-your-shell/package.nix
new file mode 100644
index 000000000000..f40f7d43cc32
--- /dev/null
+++ b/pkgs/by-name/ni/nix-your-shell/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, nix-update-script
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "nix-your-shell";
+  version = "1.4.5";
+
+  src = fetchFromGitHub {
+    owner = "MercuryTechnologies";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-gjOvAy15y4WJ4LMmiF17nuY6aAsC1V7/zZ+nt+xDh24=";
+  };
+
+  cargoHash = "sha256-EyE/Sv8cY/e8uf4b/7M3kJhd/l+dZS62np58xICF77U=";
+
+  meta = with lib; {
+    mainProgram = "nix-your-shell";
+    description = "A `nix` and `nix-shell` wrapper for shells other than `bash`";
+    homepage = "https://github.com/MercuryTechnologies/nix-your-shell";
+    license = [ licenses.mit ];
+    maintainers = [ maintainers._9999years ];
+  };
+
+  passthru.updateScript = nix-update-script { };
+}
diff --git a/pkgs/shells/nix-your-shell/default.nix b/pkgs/shells/nix-your-shell/default.nix
deleted file mode 100644
index f40f7d43cc32..000000000000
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
-  version = "1.4.5";
-
-  src = fetchFromGitHub {
-    owner = "MercuryTechnologies";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-gjOvAy15y4WJ4LMmiF17nuY6aAsC1V7/zZ+nt+xDh24=";
-  };
-
-  cargoHash = "sha256-EyE/Sv8cY/e8uf4b/7M3kJhd/l+dZS62np58xICF77U=";
-
-  meta = with lib; {
-    mainProgram = "nix-your-shell";
-    description = "A `nix` and `nix-shell` wrapper for shells other than `bash`";
-    homepage = "https://github.com/MercuryTechnologies/nix-your-shell";
-    license = [ licenses.mit ];
-    maintainers = [ maintainers._9999years ];
-  };
-
-  passthru.updateScript = nix-update-script { };
-}
