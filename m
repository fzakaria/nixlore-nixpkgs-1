From: "ramboman" <ramboman777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.fetchers: Add uppercase proxy environment variables
Date: Fri, 26 Apr 2024 07:37:45 +0000
Message-ID: <306928.patch.3ce107975351@nixpkgs.nixlore.dev>
In-Reply-To: <306928@nixpkgs.nixlore.dev>
References: <306928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306928/commits/3ce10797535119f1e84770a97395f8d0afe18950
X-GitHub-Login: ramboman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [Nix installer](https://github.com/NixOS/nix/blob/84e0c464f11b34fa7d5ca26dcf98a91c4d596d59/scripts/install-systemd-multi-user.sh#L38) and the [documentation](https://github.com/NixOS/nix/blob/84e0c464f11b34fa7d5ca26dcf98a91c4d596d59/doc/manual/src/installation/env-variables.md#L54-L56) state that they support uppercase proxy environment variables. [lib/fetchers.nix](https://github.com/NixOS/nixpkgs/blob/165090ed665fd56e1cabc4e2ac3b3b5524596a6a/lib/fetchers.nix#L10) only supports lowercase proxy environment variables.

Fix: [nix#10491](https://github.com/NixOS/nix/issues/10491)
---
 lib/fetchers.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/fetchers.nix b/lib/fetchers.nix
index 1107353b51dd..e94c611299be 100644
--- a/lib/fetchers.nix
+++ b/lib/fetchers.nix
@@ -8,6 +8,7 @@
     # derivation like fetchurl is allowed to do so since its result is
     # by definition pure.
     "http_proxy" "https_proxy" "ftp_proxy" "all_proxy" "no_proxy"
+    "HTTP_PROXY" "HTTPS_PROXY" "FTP_PROXY" "ALL_PROXY" "NO_PROXY"
   ];
 
 }
