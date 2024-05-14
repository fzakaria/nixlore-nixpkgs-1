From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netbox: export used python
Date: Tue, 14 May 2024 13:35:13 +0000
Message-ID: <311657.patch.cf15b1f6e9d1@nixpkgs.nixlore.dev>
In-Reply-To: <311657@nixpkgs.nixlore.dev>
References: <311657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311657/commits/cf15b1f6e9d1c4cf5c77e8c99092925052f0865a
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

used in order to figure out if we can test a given NetBox plugin
---
 pkgs/servers/web-apps/netbox/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/web-apps/netbox/generic.nix b/pkgs/servers/web-apps/netbox/generic.nix
index 862b817be90e..c7a5225a66e3 100644
--- a/pkgs/servers/web-apps/netbox/generic.nix
+++ b/pkgs/servers/web-apps/netbox/generic.nix
@@ -92,6 +92,7 @@
       '';
 
       passthru = {
+        python = python3;
         # PYTHONPATH of all dependencies used by the package
         pythonPath = python3.pkgs.makePythonPath propagatedBuildInputs;
         gunicorn = python3.pkgs.gunicorn;
