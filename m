From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mailman: increase uwsgi buffer size
Date: Mon, 09 Dec 2024 23:51:53 +0000
Message-ID: <363760.patch.9ac83bcd08d5@nixpkgs.nixlore.dev>
In-Reply-To: <363760@nixpkgs.nixlore.dev>
References: <363760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363760/commits/9ac83bcd08d5b730e0109e57d4c26bc1f98b23b3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise results in 502 bad gateway errors with some clients (which send a lot of cookies?)

Change-Id: I9aadedb7acde0388f060dbb82ccd8788f41ff0e6
(cherry picked from commit 4d8e8de0d9d66dfb2ee172e2cb3a854522eee6bc)
---
 nixos/modules/services/mail/mailman.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
index 326052731a31..e3c014a6c655 100644
--- a/nixos/modules/services/mail/mailman.nix
+++ b/nixos/modules/services/mail/mailman.nix
@@ -595,6 +595,7 @@ in {
             plugins = ["python3"];
             home = webEnv;
             http = "127.0.0.1:18507";
+            buffer-size = 8192;
           }
           // (if cfg.serve.virtualRoot == "/"
             then { module = "mailman_web.wsgi:application"; }
