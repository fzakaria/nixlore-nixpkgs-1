From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mailmanPackages.postorius: add optional markdown dependencies
Date: Mon, 05 Aug 2024 18:43:34 +0000
Message-ID: <332536.patch.2cbb46a11831@nixpkgs.nixlore.dev>
In-Reply-To: <332536@nixpkgs.nixlore.dev>
References: <332536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332536/commits/2cbb46a118314e29de030314ffca675142ef9c3d
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/mailman/postorius/-/blob/v1.3.10/setup.py#L59
---
 pkgs/servers/mail/mailman/postorius.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/mail/mailman/postorius.nix b/pkgs/servers/mail/mailman/postorius.nix
index ee4461227c37..aef190e0dc07 100644
--- a/pkgs/servers/mail/mailman/postorius.nix
+++ b/pkgs/servers/mail/mailman/postorius.nix
@@ -14,7 +14,9 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [ django-mailman3 readme-renderer ];
+  dependencies = [ django-mailman3 readme-renderer ]
+    # support markdown rendering of descriptions (and emails)
+    ++ readme-renderer.optional-dependencies.md;
 
   nativeCheckInputs = [ beautifulsoup4 vcrpy mock ];
 
