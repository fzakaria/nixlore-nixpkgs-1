From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stalwart-mail: fix issue where webadmin interface disappears after some time
Date: Fri, 11 Oct 2024 00:35:22 +0000
Message-ID: <347821.patch.ae5481883dbb@nixpkgs.nixlore.dev>
In-Reply-To: <347821@nixpkgs.nixlore.dev>
References: <347821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347821/commits/ae5481883dbb98f7276969849ec42110a26c0f5d
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/stalwart-mail.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
index aabe46d607a8..9985e49067a9 100644
--- a/nixos/modules/services/mail/stalwart-mail.nix
+++ b/nixos/modules/services/mail/stalwart-mail.nix
@@ -82,6 +82,7 @@ in {
       ) {
         webadmin = lib.mkDefault "file://${cfg.package.webadmin}/webadmin.zip";
       };
+      webadmin.path = "/var/cache/stalwart-mail";
     };
 
     # This service stores a potentially large amount of data.
@@ -117,6 +118,7 @@ in {
           StandardOutput = "journal";
           StandardError = "journal";
 
+          CacheDirectory = "stalwart-mail";
           StateDirectory = "stalwart-mail";
 
           # Bind standard privileged ports
