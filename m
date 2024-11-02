From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tailor: drop
Date: Sat, 02 Nov 2024 15:57:54 +0000
Message-ID: <353156.patch.e620644e104a@nixpkgs.nixlore.dev>
In-Reply-To: <353156@nixpkgs.nixlore.dev>
References: <353156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353156/commits/e620644e104a08ef6e7798b88fbe70022083b114
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmaintained package that no longer builds; last upstream update was
three years ago.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../version-management/tailor/default.nix     | 38 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/applications/version-management/tailor/default.nix

diff --git a/pkgs/applications/version-management/tailor/default.nix b/pkgs/applications/version-management/tailor/default.nix
deleted file mode 100644
index a195c51358ef..000000000000
--- a/pkgs/applications/version-management/tailor/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib
-, python3
-, fetchurl
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "tailor";
-  version = "0.9.37";
-
-  src = fetchurl {
-    url = "https://gitlab.com/ports1/tailor/-/archive/0.937/tailor-0.937.tar.gz";
-    hash = "sha256-Bdf8ZCRsbCsFz1GRxyQxxndXSsm8oOL2738m9UxOTVc=";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [
-    future
-  ];
-
-  # AssertionError: Tailor Darcs repository not found!
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Tool to migrate changesets between various kinds of version control system";
-    longDescription = ''
-      With its ability to "translate the history" from one VCS kind to another,
-      this tool makes it easier to keep the upstream changes merged in
-      a own branch of a product.
-
-      Tailor is able to fetch the history from Arch, Bazaar, CVS, Darcs, Monotone,
-      Perforce or Subversion and rewrite it over Aegis, Bazaar, CVS, Darcs, Git,
-      Mercurial, Monotone and Subversion.
-    '';
-    homepage = "https://gitlab.com/ports1/tailor";
-    license = licenses.gpl1Plus;
-    platforms = platforms.unix;
-    mainProgram = "tailor";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cfbc05fa7739..a3a8d4ad7fbf 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1145,6 +1145,7 @@ mapAliases {
   ### T ###
 
   tabula = throw "tabula has been removed from nixpkgs, as it was broken"; # Added 2024-07-15
+  tailor = throw "'tailor' has been removed from nixpkgs, as it was unmaintained upstream."; # Added 2024-11-02
   tangogps = throw "'tangogps' has been renamed to/replaced by 'foxtrotgps'"; # Converted to throw 2024-10-17
   taskwarrior = lib.warn "taskwarrior was replaced by taskwarrior3, which requires manual transition from taskwarrior 2.6, read upstream's docs: https://taskwarrior.org/docs/upgrade-3/" taskwarrior2;
   taplo-cli = taplo; # Added 2022-07-30
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c64bfa6a756a..fce375d1b02d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32541,8 +32541,6 @@ with pkgs;
 
   tahoe-lafs = callPackage ../tools/networking/p2p/tahoe-lafs { };
 
-  tailor = callPackage ../applications/version-management/tailor { };
-
   tailor-gui = callPackage ../os-specific/linux/tailor-gui { };
 
   taizen = callPackage ../applications/misc/taizen { };
