From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] hylafaxplus: enable parallel building
Date: Fri, 24 Jan 2025 15:20:15 +0000
Message-ID: <376418.patch.cc4b18c542c7@nixpkgs.nixlore.dev>
In-Reply-To: <376418@nixpkgs.nixlore.dev>
References: <376418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376418/commits/cc4b18c542c706a7a380510d2a0811eab908d400
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least on my machine, a dozen rebuilds always succeeded.
---
 pkgs/by-name/hy/hylafaxplus/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/hy/hylafaxplus/package.nix b/pkgs/by-name/hy/hylafaxplus/package.nix
index 9ed2ca47a780..c2b512a8b7bf 100644
--- a/pkgs/by-name/hy/hylafaxplus/package.nix
+++ b/pkgs/by-name/hy/hylafaxplus/package.nix
@@ -91,9 +91,6 @@ stdenv.mkDerivation (finalAttrs: {
     openldap # optional
     pam # optional
   ];
-  # Disable parallel build, errors:
-  #  *** No rule to make target '../util/libfaxutil.so.7.0.4', needed by 'faxmsg'.  Stop.
-  enableParallelBuilding = false;
 
   postPatch = ". ${postPatch}";
   dontAddPrefix = true;
