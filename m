From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stalwart-mail: package upstream systemd unit
Date: Wed, 22 May 2024 10:24:56 +0000
Message-ID: <313634.patch.336232debdc9@nixpkgs.nixlore.dev>
In-Reply-To: <313634@nixpkgs.nixlore.dev>
References: <313634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313634/commits/336232debdc95311595c1ce56ef8690dcd334eda
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/stalwart-mail.nix | 2 ++
 pkgs/by-name/st/stalwart-mail/package.nix     | 7 +++++++
 2 files changed, 9 insertions(+)

diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
index 6a0725f32808..ed3c5389354c 100644
--- a/nixos/modules/services/mail/stalwart-mail.nix
+++ b/nixos/modules/services/mail/stalwart-mail.nix
@@ -81,11 +81,13 @@ in {
       services.stalwart-mail = {
         wantedBy = [ "multi-user.target" ];
         after = [ "local-fs.target" "network.target" ];
+
         preStart = if useLegacyStorage then ''
           mkdir -p ${dataDir}/{queue,reports,data/blobs}
         '' else ''
           mkdir -p ${dataDir}/{queue,reports,db}
         '';
+
         serviceConfig = {
           ExecStart = [
             ""
diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
index 68e0d97bebb5..5ef0a24af0be 100644
--- a/pkgs/by-name/st/stalwart-mail/package.nix
+++ b/pkgs/by-name/st/stalwart-mail/package.nix
@@ -62,6 +62,13 @@ rustPlatform.buildRustPackage {
     ROCKSDB_LIB_DIR = "${rocksdb}/lib";
   };
 
+  postInstall = ''
+    mkdir -p $out/lib/systemd/system
+
+    substitute resources/systemd/stalwart-mail.service $out/lib/systemd/system/stalwart-mail.service \
+      --replace "__PATH__" "$out"
+  '';
+
   # Tests require reading to /etc/resolv.conf
   doCheck = false;
 
