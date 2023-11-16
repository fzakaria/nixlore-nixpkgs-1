From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awscli2: override version of old python pkgs too
Date: Thu, 16 Nov 2023 11:51:43 +0000
Message-ID: <267878.patch.7560f44507c1@nixpkgs.nixlore.dev>
In-Reply-To: <267878@nixpkgs.nixlore.dev>
References: <267878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267878/commits/7560f44507c1c4a416c425b77391a37887ad4f7e
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the version in the store path of the overriden packages.
---
 pkgs/tools/admin/awscli2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
index b59f702701f7..6dea6d80d48d 100644
--- a/pkgs/tools/admin/awscli2/default.nix
+++ b/pkgs/tools/admin/awscli2/default.nix
@@ -14,12 +14,14 @@ let
   py = python3 // {
     pkgs = python3.pkgs.overrideScope (final: prev: {
       ruamel-yaml = prev.ruamel-yaml.overridePythonAttrs (prev: {
+        version = "0.17.21";
         src = prev.src.override {
           version = "0.17.21";
           hash = "sha256-i3zml6LyEnUqNcGsQURx3BbEJMlXO+SSa1b/P10jt68=";
         };
       });
       urllib3 = prev.urllib3.overridePythonAttrs (prev: {
+        version = "1.26.18";
         format = "setuptools";
         src = prev.src.override {
           version = "1.26.18";
