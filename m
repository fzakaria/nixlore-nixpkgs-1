From: "Thomas Dy" <thatsmydoing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/certmgr: include scheme in default defaultRemote
Date: Wed, 05 Feb 2025 20:01:53 +0000
Message-ID: <379688.patch.f18ab60d8243@nixpkgs.nixlore.dev>
In-Reply-To: <379688@nixpkgs.nixlore.dev>
References: <379688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379688/commits/f18ab60d8243c38d18c7262e5ef4db069708d004
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New go versions are more strict with url parsing and require the scheme
to be present when passing in a url with a hostname.
---
 nixos/modules/services/security/certmgr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
index 6a744e572101..483b16dcb909 100644
--- a/nixos/modules/services/security/certmgr.nix
+++ b/nixos/modules/services/security/certmgr.nix
@@ -48,7 +48,7 @@ in
 
     defaultRemote = lib.mkOption {
       type = lib.types.str;
-      default = "127.0.0.1:8888";
+      default = "http://127.0.0.1:8888";
       description = "The default CA host:port to use.";
     };
 
