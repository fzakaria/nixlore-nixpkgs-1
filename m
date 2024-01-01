From: "w3irdrobot" <rob@w3ird.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update himalaya to v1.0.0-beta
Date: Mon, 01 Jan 2024 23:15:27 +0000
Message-ID: <278163.patch.6b6368f41532@nixpkgs.nixlore.dev>
In-Reply-To: <278163@nixpkgs.nixlore.dev>
References: <278163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278163/commits/6b6368f415323921a3ffcb6c45ef0ef261742aa8
X-GitHub-Login: w3irdrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mailreaders/himalaya/default.nix          | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
index 96b5b9bbcac4..1a775b8bc271 100644
--- a/pkgs/applications/networking/mailreaders/himalaya/default.nix
+++ b/pkgs/applications/networking/mailreaders/himalaya/default.nix
@@ -1,5 +1,5 @@
 { lib
-, rustPlatform
+, rustPackages_1_70
 , fetchFromGitHub
 , stdenv
 , installShellFiles
@@ -15,18 +15,21 @@
 , withSmtpSender ? true
 }:
 
+let
+  rustPlatform = rustPackages_1_70.rustPlatform;
+in
 rustPlatform.buildRustPackage rec {
   pname = "himalaya";
-  version = "0.7.1";
+  version = "1.0.0-beta";
 
   src = fetchFromGitHub {
     owner = "soywod";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-yAfNH9LSXlS/Hzi5kAuur5BX2vITMucprDzxhlV8RiY=";
+    sha256 = "sha256-39XYtxmo/12hkCS7zVIQi3UbLzaIKH1OwfdDB/ghU98=";
   };
 
-  cargoSha256 = "sha256-FXfh6T8dNsnD/V/wYSMDWs+ll0d1jg1Dc3cQT39b0ws=";
+  cargoSha256 = "sha256-HIDmBPrcOcK2coTaD4v8ntIZrv2SwTa8vUTG8Ky4RhM=";
 
   nativeBuildInputs = [ ]
     ++ lib.optional (installManPages || installShellCompletions) installShellFiles
@@ -37,10 +40,10 @@ rustPlatform.buildRustPackage rec {
     ++ lib.optional withNotmuchBackend notmuch;
 
   buildNoDefaultFeatures = true;
-  buildFeatures = [ ]
-    ++ lib.optional withImapBackend "imap-backend"
-    ++ lib.optional withNotmuchBackend "notmuch-backend"
-    ++ lib.optional withSmtpSender "smtp-sender";
+  buildFeatures = [ "maildir" "sendmail" ]
+    ++ lib.optional withImapBackend "imap"
+    ++ lib.optional withNotmuchBackend "notmuch"
+    ++ lib.optional withSmtpSender "smtp";
 
   postInstall = lib.optionalString installManPages ''
     mkdir -p $out/man
