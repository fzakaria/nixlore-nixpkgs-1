From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lttng-ust: remove unnecessary hardeningDisable
Date: Mon, 02 Jun 2025 17:05:05 +0000
Message-ID: <413294.patch.47ba72e4404e@nixpkgs.nixlore.dev>
In-Reply-To: <413294@nixpkgs.nixlore.dev>
References: <413294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413294/commits/47ba72e4404e79a95933d83a142bb70489f37cad
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lt/lttng-ust/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/lt/lttng-ust/package.nix b/pkgs/by-name/lt/lttng-ust/package.nix
index 6da923e81f63..689c71cbb601 100644
--- a/pkgs/by-name/lt/lttng-ust/package.nix
+++ b/pkgs/by-name/lt/lttng-ust/package.nix
@@ -48,8 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs .
   '';
 
-  hardeningDisable = [ "trivialautovarinit" ];
-
   configureFlags = [ "--disable-examples" ];
 
   strictDeps = true;
