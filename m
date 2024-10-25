From: "Jennifer Graul" <jgraul@relaix.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librenms: add python-memcached to python-env
Date: Fri, 25 Oct 2024 14:20:26 +0000
Message-ID: <351183.patch.d19586fd62de@nixpkgs.nixlore.dev>
In-Reply-To: <351183@nixpkgs.nixlore.dev>
References: <351183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351183/commits/d19586fd62dede490a4c7506c04f505bfd3f92b7
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LibreNMS seems to need python-memcached since 24.9 for distributed
pollers. This commit adds it to its python-env.
---
 pkgs/servers/monitoring/librenms/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/monitoring/librenms/default.nix b/pkgs/servers/monitoring/librenms/default.nix
index 7555d77baf40..2697fea5d096 100644
--- a/pkgs/servers/monitoring/librenms/default.nix
+++ b/pkgs/servers/monitoring/librenms/default.nix
@@ -53,6 +53,7 @@ in phpPackage.buildComposerProject rec {
     (python3.withPackages (ps: with ps; [
       pymysql
       python-dotenv
+      python-memcached
       redis
       setuptools
       psutil
