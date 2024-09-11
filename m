From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash: `badPlatforms` `mingw`
Date: Wed, 11 Sep 2024 20:43:10 +0000
Message-ID: <341247.patch.965404167fc2@nixpkgs.nixlore.dev>
In-Reply-To: <341247@nixpkgs.nixlore.dev>
References: <341247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341247/commits/965404167fc221de5f86c357b00af92416e37f0f
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bash` doesn't compile for `mingw`

https://www.github.com/NixOS/nixpkgs/issues/333338
---
 pkgs/shells/bash/5.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index b2167b9ef7fa..614b3c377ea2 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -151,6 +151,8 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.gpl3Plus;
     platforms = platforms.all;
+    # https://github.com/NixOS/nixpkgs/issues/333338
+    badPlatforms = [ lib.systems.inspect.patterns.isMinGW ];
     maintainers = [ ];
     mainProgram = "bash";
   };
