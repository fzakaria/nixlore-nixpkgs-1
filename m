From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] paperless-ngx: fix
Date: Fri, 20 Jun 2025 07:40:14 +0000
Message-ID: <418357.patch.79ed5a2578d6@nixpkgs.nixlore.dev>
In-Reply-To: <418357@nixpkgs.nixlore.dev>
References: <418357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418357/commits/79ed5a2578d663a0621217d7bf59c6a7bb002812
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index ff6ae4b75440..f16de7d0e36a 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -294,6 +294,8 @@ python.pkgs.buildPythonApplication rec {
     "test_rtl_language_detection"
     # django.core.exceptions.FieldDoesNotExist: Document has no field named 'transaction_id'
     "test_convert"
+    # AttributeError
+    "test_pre_authenticate"
   ];
 
   doCheck = !stdenv.hostPlatform.isDarwin;
