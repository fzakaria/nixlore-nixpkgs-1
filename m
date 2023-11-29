From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/vdirsyncer: set services.radicale.settings.auth.type
Date: Wed, 29 Nov 2023 20:25:27 +0000
Message-ID: <271024.patch.a9289ca41911@nixpkgs.nixlore.dev>
In-Reply-To: <271024@nixpkgs.nixlore.dev>
References: <271024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271024/commits/a9289ca4191147c9bf6581225a6e13a5b9bd7753
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see #391531
---
 nixos/tests/vdirsyncer.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/vdirsyncer.nix b/nixos/tests/vdirsyncer.nix
index 2376a6d689a1..1267967dac97 100644
--- a/nixos/tests/vdirsyncer.nix
+++ b/nixos/tests/vdirsyncer.nix
@@ -153,7 +153,11 @@ import ./make-test-python.nix (
 
     nodes = {
       machine = {
-        services.radicale.enable = true;
+        services.radicale = {
+          enable = true;
+          settings.auth.type = "none";
+        };
+
         services.xandikos = {
           enable = true;
           extraOptions = [ "--autocreate" ];
