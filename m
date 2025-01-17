From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] mailmanPackages: pin older django-allauth
Date: Fri, 17 Jan 2025 23:41:56 +0000
Message-ID: <374674.patch.97d6186f94a5@nixpkgs.nixlore.dev>
In-Reply-To: <374674@nixpkgs.nixlore.dev>
References: <374674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374674/commits/97d6186f94a5b7a890bef0f9de5f2bbfe9deece7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/mailman/python.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/mail/mailman/python.nix b/pkgs/servers/mail/mailman/python.nix
index dc7601afa8da..719f97dd4d12 100644
--- a/pkgs/servers/mail/mailman/python.nix
+++ b/pkgs/servers/mail/mailman/python.nix
@@ -1,4 +1,4 @@
-{ python3, fetchPypi, lib, overlay ? (_: _: {}) }:
+{ python3, lib, overlay ? (_: _: {}) }:
 
 lib.fix (self: python3.override {
   inherit self;
@@ -20,6 +20,14 @@ lib.fix (self: python3.override {
         [2] f931bc81d63f5cfda55ac73d754c87b3fd63b291
       */
 
+      django-allauth = super.django-allauth.overrideAttrs (new: { src, ... }: {
+        version = "0.63.6";
+        src = src.override {
+          tag = new.version;
+          hash = "sha256-13/QbA//wyHE9yMB7Jy/sJEyqPKxiMN+CZwSc4U6okU=";
+        };
+      });
+
       # the redis python library only supports hiredis 3+ from version 5.1.0 onwards
       hiredis = super.hiredis.overrideAttrs (new: { src, ... }: {
         version = "3.1.0";
