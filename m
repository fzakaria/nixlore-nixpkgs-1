From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python312Packages.certbot-dns-rfc2136: ignore DeprecationWarning
Date: Fri, 29 Nov 2024 10:20:50 +0000
Message-ID: <360097.patch.0584dc20f9c6@nixpkgs.nixlore.dev>
In-Reply-To: <360097@nixpkgs.nixlore.dev>
References: <360097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360097/commits/0584dc20f9c61201e73df2f481f824de287b8acb
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3dcad335b14fee939b4c2ae5c51f47b91a78072a)
---
 .../development/python-modules/certbot-dns-rfc2136/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/certbot-dns-rfc2136/default.nix b/pkgs/development/python-modules/certbot-dns-rfc2136/default.nix
index d4883bd2ad02..c0910bdf40f8 100644
--- a/pkgs/development/python-modules/certbot-dns-rfc2136/default.nix
+++ b/pkgs/development/python-modules/certbot-dns-rfc2136/default.nix
@@ -28,7 +28,8 @@ buildPythonPackage rec {
     "-o cache_dir=$(mktemp -d)"
 
     # Monitor https://github.com/certbot/certbot/issues/9606 for a solution
-    "-W 'ignore:pkg_resources is deprecated as an API:DeprecationWarning'"
+    "-W"
+    "ignore::DeprecationWarning"
   ];
 
   meta = certbot.meta // {
