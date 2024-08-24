From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysuser: slightly better assertions message
Date: Sat, 24 Aug 2024 17:20:38 +0000
Message-ID: <337054.patch.7211a81060d3@nixpkgs.nixlore.dev>
In-Reply-To: <337054@nixpkgs.nixlore.dev>
References: <337054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337054/commits/7211a81060d3b3a56e3a915f7d171c4dc52b4628
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/sysusers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/sysusers.nix b/nixos/modules/system/boot/systemd/sysusers.nix
index 8d401436daa1..98f93f25c54d 100644
--- a/nixos/modules/system/boot/systemd/sysusers.nix
+++ b/nixos/modules/system/boot/systemd/sysusers.nix
@@ -82,7 +82,7 @@ in
       (username: opts: {
         assertion = (opts.password == opts.initialPassword || opts.password == null) &&
           (opts.hashedPassword == opts.initialHashedPassword || opts.hashedPassword == null);
-        message = "${username} uses password or hashedPassword. systemd-sysupdate only supports initial passwords. It'll never update your passwords.";
+        message = "user '${username}' uses password or hashedPassword. systemd-sysupdate only supports initial passwords. It'll never update your passwords.";
       })
       systemUsers;
 
