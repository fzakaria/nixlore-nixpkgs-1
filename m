From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "home-assistant: disable django_4 tests"
Date: Mon, 01 Apr 2024 19:09:24 +0000
Message-ID: <300767.patch.5f3893140b14@nixpkgs.nixlore.dev>
In-Reply-To: <300767@nixpkgs.nixlore.dev>
References: <300767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300767/commits/5f3893140b147526e4b6f8b6835e75b862d58555
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f8b4e287b9f144133ab41e2caaa4ef9c4f1febe4.

We're instead disabling the failing test on the django derivation.
---
 pkgs/servers/home-assistant/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 1238170a8d9c..797b2ecae5f6 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -153,11 +153,6 @@ let
         doCheck = false;
       });
 
-      # https://cache.nixos.org/log/srr8kfhx8hzl60hxjpl2vkhbh3y4wmmn-python3.12-django-4.2.11.drv
-      django_4 = super.django_4.overridePythonAttrs {
-        doCheck = false;
-      };
-
       dsmr-parser = super.dsmr-parser.overridePythonAttrs (oldAttrs: rec {
         version = "1.3.1";
         src = fetchFromGitHub {
