From: =?utf-8?q?Vojt=C4=9Bch_K=C3=A1n=C4=9B?= <vojtech.kane@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dhcpcd: fix typo in documentation
Date: Thu, 03 Apr 2025 09:07:56 +0000
Message-ID: <395710.patch.56dc1190e597@nixpkgs.nixlore.dev>
In-Reply-To: <395710@nixpkgs.nixlore.dev>
References: <395710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395710/commits/56dc1190e59755d9d13f89373f04a996c5bb49c4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manpage of dhcpcd says:

>If any interface reports a working carrier then dhcpcd will try to
>obtain a lease before forking to the background, otherwise it will fork
>right away.

(cherry picked from commit b25b9e656abbda54abbc37b725ff1bc61c949b60)
---
 nixos/modules/services/networking/dhcpcd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index eba8ba03e949..2bb79c3f5d76 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -226,7 +226,7 @@ in
         (IPv4 or IPv6) to be assigned. If set to "both", dhcpcd will wait for
         both an IPv4 and an IPv6 address before forking.
         The option "if-carrier-up" is equivalent to "any" if either ethernet
-        is plugged nor WiFi is powered, and to "background" otherwise.
+        is plugged or WiFi is powered, and to "background" otherwise.
       '';
     };
 
