From: "Behrad Jafari" <55258336+BehradJi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add `recurseIntoAttrs` to `interception-tools-plugins`
Date: Tue, 05 Dec 2023 09:01:45 +0000
Message-ID: <272222.patch.3c86f6b645a0@nixpkgs.nixlore.dev>
In-Reply-To: <272222@nixpkgs.nixlore.dev>
References: <272222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272222/commits/3c86f6b645a0e3463ba5e025ce2662b4ea4f337c
X-GitHub-Login: BehradJi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did what @infinisil said in NixOS#192487
" The definition of interception-tools-plugins needs a `recurseIntoAttrs` to expose nested packages "
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98b3688b0388..1db530facbb3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7100,7 +7100,7 @@ with pkgs;
   ibus-theme-tools = callPackage ../tools/misc/ibus-theme-tools { };
 
   interception-tools = callPackage ../tools/inputmethods/interception-tools { };
-  interception-tools-plugins = {
+  interception-tools-plugins = recurseIntoAttrs {
     caps2esc = callPackage ../tools/inputmethods/interception-tools/caps2esc.nix { };
     dual-function-keys = callPackage ../tools/inputmethods/interception-tools/dual-function-keys.nix { };
   };
