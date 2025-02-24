From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] public-inbox: use Xapian over SearchXapian
Date: Mon, 24 Feb 2025 17:34:16 +0000
Message-ID: <384817.patch.690125956e83@nixpkgs.nixlore.dev>
In-Reply-To: <384817@nixpkgs.nixlore.dev>
References: <384817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384817/commits/690125956e835a7ef18029515ebace16c6bb39b0
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SearchXapian no longer builds with / supports (?) the xapian 1.4 version
we are shipping in nixpkgs.
---
 pkgs/servers/mail/public-inbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mail/public-inbox/default.nix b/pkgs/servers/mail/public-inbox/default.nix
index 9360f1bef003..90d699a24ffb 100644
--- a/pkgs/servers/mail/public-inbox/default.nix
+++ b/pkgs/servers/mail/public-inbox/default.nix
@@ -38,7 +38,7 @@
   Plack,
   PlackMiddlewareReverseProxy,
   PlackTestExternalServer,
-  SearchXapian,
+  Xapian,
   TestSimple13,
   TimeDate,
   URI,
@@ -128,7 +128,7 @@ buildPerlPackage rec {
     ParseRecDescent
     Plack
     PlackMiddlewareReverseProxy
-    SearchXapian
+    Xapian
     TimeDate
     URI
     libgit2 # For Gcf2
