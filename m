From: "Markus" <ciapa@ciapa.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkcut: add hidden setuptools dependency
Date: Fri, 09 Feb 2024 18:55:41 +0000
Message-ID: <287547.patch.63f2d4e07659@nixpkgs.nixlore.dev>
In-Reply-To: <287547@nixpkgs.nixlore.dev>
References: <287547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287547/commits/63f2d4e07659c91ab4bd5a10e5d8c3c5fce1a5e6
X-GitHub-Login: Hayajiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inkcut requires setuptools to be available. This is not clearly
documented, but is hinted at in the official documentation.

Previously, inkcut started just fine, probably because this
dependency was provided by some other python package...
---
 pkgs/applications/misc/inkcut/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/inkcut/default.nix b/pkgs/applications/misc/inkcut/default.nix
index ce415b85ce79..36d001d62d46 100644
--- a/pkgs/applications/misc/inkcut/default.nix
+++ b/pkgs/applications/misc/inkcut/default.nix
@@ -56,6 +56,7 @@ python3.pkgs.buildPythonApplication rec {
     pycups
     qtconsole
     pyqt5
+    setuptools
   ];
 
   # QtApplication.instance() does not work during tests?
