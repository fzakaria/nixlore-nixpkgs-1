From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.django_3: communicate end of life
Date: Tue, 21 May 2024 22:48:11 +0000
Message-ID: <313501.patch.9ffcb7696f89@nixpkgs.nixlore.dev>
In-Reply-To: <313501@nixpkgs.nixlore.dev>
References: <313501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313501/commits/9ffcb7696f894a794fd36fcc5e0479833e226fa3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Django 3 was supported until 2024-04-01, and we're taking it into NixOS
24.05 under the condition of people having to opt into its consumption.

Related: #262907
---
 pkgs/development/python-modules/django/3.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/django/3.nix b/pkgs/development/python-modules/django/3.nix
index af4f123ee01e..decfbfd6f096 100644
--- a/pkgs/development/python-modules/django/3.nix
+++ b/pkgs/development/python-modules/django/3.nix
@@ -54,5 +54,8 @@ buildPythonPackage rec {
     homepage = "https://www.djangoproject.com/";
     license = licenses.bsd3;
     maintainers = with maintainers; [ georgewhewell ];
+    knownVulnerabilities = [
+      "Support for Django 3.2 ended on 2024-04-01, see https://www.djangoproject.com/download/#supported-versions."
+    ];
   };
 }
