From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] apx: add version to build flags
Date: Tue, 23 Jul 2024 21:49:12 +0000
Message-ID: <329514.patch.1c276021b506@nixpkgs.nixlore.dev>
In-Reply-To: <329514@nixpkgs.nixlore.dev>
References: <329514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329514/commits/1c276021b506f71ea711f34ac3a26f9841d6787e
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apx/package.nix b/pkgs/by-name/ap/apx/package.nix
index 54b3965d03e6..569559147a53 100644
--- a/pkgs/by-name/ap/apx/package.nix
+++ b/pkgs/by-name/ap/apx/package.nix
@@ -23,7 +23,7 @@ buildGoModule rec {
   # podman needed for apx to not error when building shell completions
   nativeBuildInputs = [ installShellFiles podman ];
 
-  ldflags = [ "-s" "-w" ];
+  ldflags = [ "-s" "-w" "-X 'main.Version=v${version}'" ];
 
   postPatch = ''
     substituteInPlace config/apx.json \
