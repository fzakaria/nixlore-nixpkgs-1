From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/sudo: check that sudo is enabled by default
Date: Fri, 10 Nov 2023 02:33:14 +0000
Message-ID: <266571.patch.6d475b6d95d1@nixpkgs.nixlore.dev>
In-Reply-To: <266571@nixpkgs.nixlore.dev>
References: <266571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266571/commits/6d475b6d95d1b4bd402b97a0087b1734ea65781f
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/sudo.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/sudo.nix b/nixos/tests/sudo.nix
index 1b177391488d..1fe478f0bff1 100644
--- a/nixos/tests/sudo.nix
+++ b/nixos/tests/sudo.nix
@@ -21,7 +21,8 @@ in
         };
 
         security.sudo = {
-          enable = true;
+          # Explicitly _not_ defining 'enable = true;' here, to check that sudo is enabled by default
+
           wheelNeedsPassword = false;
 
           extraConfig = ''
