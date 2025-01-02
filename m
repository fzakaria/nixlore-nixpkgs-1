From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos/automx2: drop unneeded unit directives
Date: Thu, 02 Jan 2025 00:16:40 +0000
Message-ID: <370074.patch.5387c22bdc39@nixpkgs.nixlore.dev>
In-Reply-To: <370074@nixpkgs.nixlore.dev>
References: <370074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370074/commits/5387c22bdc39d7eb0973b36dfb2db42b18245e69
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `automx2` is stateless in its current form,
there's no need for `StateDirectory=` and
`WorkingDirectory=`.
---
 nixos/modules/services/mail/automx2.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/mail/automx2.nix b/nixos/modules/services/mail/automx2.nix
index f51969f17084..14a10cf6d94d 100644
--- a/nixos/modules/services/mail/automx2.nix
+++ b/nixos/modules/services/mail/automx2.nix
@@ -185,10 +185,8 @@ in
           pkgs.python3.buildEnv.override { extraLibs = [ cfg.package ]; }
         }/bin/flask run --host=127.0.0.1 --port=${toString cfg.port}";
         Restart = "always";
-        StateDirectory = "automx2";
         DynamicUser = true;
         User = "automx2";
-        WorkingDirectory = "/var/lib/automx2";
       };
       unitConfig = {
         Description = "Service to automatically configure mail clients";
