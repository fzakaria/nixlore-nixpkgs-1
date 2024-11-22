From: "Jacob Metz" <118211664+JacobMetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Remove unused smtpSenderPass configuration from ntfy-sh module
Date: Fri, 22 Nov 2024 22:00:37 +0000
Message-ID: <358260.patch.3c8b8ffcf9dd@nixpkgs.nixlore.dev>
In-Reply-To: <358260@nixpkgs.nixlore.dev>
References: <358260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358260/commits/3c8b8ffcf9ddc29115fb14fcd16c749d33fafbf5
X-GitHub-Login: user12349872398470129740892375
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Franz Pletz <fpletz@fnordicwalking.de>
---
 nixos/modules/services/misc/ntfy-sh.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
index 7e5d5e392443..a86df06c452d 100644
--- a/nixos/modules/services/misc/ntfy-sh.nix
+++ b/nixos/modules/services/misc/ntfy-sh.nix
@@ -23,16 +23,6 @@ in
       description = "Primary group of ntfy-sh user.";
     };
 
-    smtpSenderPass = lib.mkOption {
-      type = lib.types.str;
-      default = "";
-      description = ''
-        The password for the SMTP sender.
-        For improved security, consider using 'smtpSenderPassFile' instead
-        which keeps credentials out of the Nix store.
-      '';
-    };
-
     smtpSenderPassFile = lib.mkOption {
       type = lib.types.nullOr lib.types.path;
       default = null;
