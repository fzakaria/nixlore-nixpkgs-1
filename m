From: "mcmah309" <dillonmcmahon79@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix: Fix conda-shell environment first creation issue
Date: Tue, 02 Jan 2024 08:36:45 +0000
Message-ID: <278230.patch.0a29d8368f0f@nixpkgs.nixlore.dev>
In-Reply-To: <278230@nixpkgs.nixlore.dev>
References: <278230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278230/commits/0a29d8368f0f479a60c535ee580719f9eb68d138
X-GitHub-Login: mcmah309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/conda/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/conda/default.nix b/pkgs/tools/package-management/conda/default.nix
index b20165a07861..6c346bc0e1f2 100644
--- a/pkgs/tools/package-management/conda/default.nix
+++ b/pkgs/tools/package-management/conda/default.nix
@@ -77,7 +77,11 @@ in
       export QTCOMPOSE=${xorg.libX11}/share/X11/locale
       export LIBARCHIVE=${libarchive.lib}/lib/libarchive.so
       # Allows `conda activate` to work properly
-      source ${installationPath}/etc/profile.d/conda.sh
+      condaSh=${installationPath}/etc/profile.d/conda.sh
+      if [ ! -f $condaSh ]; then 
+        conda-install
+      fi
+      source $condaSh
     '';
 
     runScript = "bash -l";
