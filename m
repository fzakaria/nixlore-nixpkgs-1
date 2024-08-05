From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mailmanPackages.postorius: convert to pyproject
Date: Mon, 05 Aug 2024 18:43:33 +0000
Message-ID: <332536.patch.9ada9f99d138@nixpkgs.nixlore.dev>
In-Reply-To: <332536@nixpkgs.nixlore.dev>
References: <332536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332536/commits/9ada9f99d138ad552566afd70f712e46a39a7569
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/mailman/postorius.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/mail/mailman/postorius.nix b/pkgs/servers/mail/mailman/postorius.nix
index 1f3171f18a7f..ee4461227c37 100644
--- a/pkgs/servers/mail/mailman/postorius.nix
+++ b/pkgs/servers/mail/mailman/postorius.nix
@@ -5,13 +5,17 @@ with python3.pkgs;
 buildPythonPackage rec {
   pname = "postorius";
   version = "1.3.10";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-GmbIqO+03LgbUxJ1nTStXrYN3t2MfvzbeYRAipfTW1o=";
   };
 
-  propagatedBuildInputs = [ django-mailman3 readme-renderer ];
+  build-system = [ setuptools ];
+
+  dependencies = [ django-mailman3 readme-renderer ];
+
   nativeCheckInputs = [ beautifulsoup4 vcrpy mock ];
 
   # Tries to connect to database.
