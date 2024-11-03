From: =?utf-8?q?Vojt=C4=9Bch_K=C3=A1n=C4=9B?= <vojtech.kane@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/darkhttpd: change listening address default to ::1
Date: Sun, 03 Nov 2024 14:32:41 +0000
Message-ID: <353402.patch.abdadde8a2fc@nixpkgs.nixlore.dev>
In-Reply-To: <353402@nixpkgs.nixlore.dev>
References: <353402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353402/commits/abdadde8a2fc4a5a2643a81eba97e39301efcaae
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We unconditionally pass --ipv6 to the binary. In older versions, setting
both --addr 127.0.0.1 and --ipv6 resulted in listening on [::],
a potential security issue. On the other hand, the binary started.

With the current version however, --ipv6 implies an IPv6 address in
--addr resulting in a crash with: "darkhttpd: malformed --addr argument"

While this commit is technically a BC-break, it should be harmless as
existing users either do not explicitly set the address and the server
refuses the start (making this change rather a fix) or they set the
address and are therefore unaffected.
---
 nixos/modules/services/web-servers/darkhttpd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/darkhttpd.nix b/nixos/modules/services/web-servers/darkhttpd.nix
index ab647b11de5d..a1583e732314 100644
--- a/nixos/modules/services/web-servers/darkhttpd.nix
+++ b/nixos/modules/services/web-servers/darkhttpd.nix
@@ -27,7 +27,7 @@ in {
     };
 
     address = mkOption {
-      default = "127.0.0.1";
+      default = "::1";
       type = str;
       description = ''
         Address to listen on.
