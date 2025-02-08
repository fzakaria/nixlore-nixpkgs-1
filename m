From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.certbot-dns-cloudflare: mark as broken
Date: Sat, 08 Feb 2025 11:42:21 +0000
Message-ID: <380324.patch.7e4759039d1a@nixpkgs.nixlore.dev>
In-Reply-To: <380324@nixpkgs.nixlore.dev>
References: <380324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380324/commits/7e4759039d1ad13c45ebbfefb56dbee203e8a4ef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/certbot/certbot/pull/10182
---
 .../python-modules/certbot-dns-cloudflare/default.nix           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/certbot-dns-cloudflare/default.nix b/pkgs/development/python-modules/certbot-dns-cloudflare/default.nix
index 1b9e10ae7113..257ed1daa9a6 100644
--- a/pkgs/development/python-modules/certbot-dns-cloudflare/default.nix
+++ b/pkgs/development/python-modules/certbot-dns-cloudflare/default.nix
@@ -37,5 +37,7 @@ buildPythonPackage rec {
 
   meta = certbot.meta // {
     description = "Cloudflare DNS Authenticator plugin for Certbot";
+    # https://github.com/certbot/certbot/pull/10182
+    broken = true;
   };
 }
