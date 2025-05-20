From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/32] fix formatting
Date: Tue, 20 May 2025 14:26:28 +0000
Message-ID: <409083.patch.948455c5a28c@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/948455c5a28c117bce87e1569644b584dfa7f8b4
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/default.nix | 3 ++-
 nixos/release.nix            | 4 +++-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index c83151a7164b..8a06af93bbc3 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -174,7 +174,8 @@ rec {
   inherit (optionsDoc) optionsJSON optionsNix optionsDocBook;
 
   # Generate the NixOS manual.
-  generateManualHTML = singlePageManual:
+  generateManualHTML =
+    singlePageManual:
     runCommand "nixos-manual-html"
       {
         nativeBuildInputs = [ buildPackages.nixos-render-docs ];
diff --git a/nixos/release.nix b/nixos/release.nix
index 6bf5394930a2..4d786bc34bad 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -186,7 +186,9 @@ rec {
   };
 
   manualHTML = buildFromConfig ({ ... }: { }) (config: config.system.build.manual.manualHTML);
-  multiPagesManualHTML = buildFromConfig ({ ... }: { }) (config: config.system.build.manual.multiPagesManualHTML);
+  multiPagesManualHTML = buildFromConfig ({ ... }: { }) (
+    config: config.system.build.manual.multiPagesManualHTML
+  );
   manual = manualHTML; # TODO(@oxij): remove eventually
   manualEpub = (buildFromConfig ({ ... }: { }) (config: config.system.build.manual.manualEpub));
   nixos-configuration-reference-manpage = buildFromConfig ({ ... }: { }) (
