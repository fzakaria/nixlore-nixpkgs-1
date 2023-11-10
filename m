From: "Steffen Beyer" <serpent@tribe-one.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/roundcube: Ignore newline at end of password file
Date: Fri, 10 Nov 2023 23:19:42 +0000
Message-ID: <266746.patch.ae5fe741ba9a@nixpkgs.nixlore.dev>
In-Reply-To: <266746@nixpkgs.nixlore.dev>
References: <266746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266746/commits/ae5fe741ba9acade281a9185139e3922811c9696
X-GitHub-Login: serpent213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/roundcube.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
index 22a4e3c451ab..a277abc1e98a 100644
--- a/nixos/modules/services/mail/roundcube.nix
+++ b/nixos/modules/services/mail/roundcube.nix
@@ -131,7 +131,7 @@ in
       ${lib.optionalString (!localDB) ''
         $password = file('${cfg.database.passwordFile}')[0];
         $password = preg_split('~\\\\.(*SKIP)(*FAIL)|\:~s', $password);
-        $password = end($password);
+        $password = rtrim(end($password));
         $password = str_replace("\\:", ":", $password);
         $password = str_replace("\\\\", "\\", $password);
       ''}
