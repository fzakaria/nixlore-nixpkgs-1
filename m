From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib: remove NIX_SSL_CERT_FILE from lib.fetchers.proxyImpureEnvVars
Date: Sat, 26 Apr 2025 00:24:01 +0000
Message-ID: <401917.patch.ad0f1ec09301@nixpkgs.nixlore.dev>
In-Reply-To: <401917@nixpkgs.nixlore.dev>
References: <401917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401917/commits/ad0f1ec09301982b84e9f42f46f9d8746759b08a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fetchers.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/lib/fetchers.nix b/lib/fetchers.nix
index dc6d8f137cb3..b85f400ba8c1 100644
--- a/lib/fetchers.nix
+++ b/lib/fetchers.nix
@@ -30,8 +30,13 @@ rec {
     "ALL_PROXY"
     "NO_PROXY"
 
-    # https proxies typically need to inject custom root CAs too
-    "NIX_SSL_CERT_FILE"
+    # "NIX_SSL_CERT_FILE" was once added to the list because
+    # usually https proxies need to inject custom root CAs.
+    # However, it was removed because it broke builds for
+    # too many people that had the variable set automatically by the
+    # nix-daemon to an unreadable path.
+    # If you still wish to use it as an impure variable, you could
+    # add it back in your local checkout, or you could apply an overlay
   ];
 
   /**
