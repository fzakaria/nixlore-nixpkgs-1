From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] earbuds: disable updateScript
Date: Fri, 17 Jan 2025 17:37:29 +0000
Message-ID: <374592.patch.9c9e6621cc40@nixpkgs.nixlore.dev>
In-Reply-To: <374592@nixpkgs.nixlore.dev>
References: <374592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374592/commits/9c9e6621cc40c2a5f7f980b968044bd5c0978d1c
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/earbuds/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ea/earbuds/package.nix b/pkgs/by-name/ea/earbuds/package.nix
index bbb2ff1cff11..68c5eab58fcf 100644
--- a/pkgs/by-name/ea/earbuds/package.nix
+++ b/pkgs/by-name/ea/earbuds/package.nix
@@ -54,10 +54,6 @@ rustPlatform.buildRustPackage {
   # versionCheckProgramArg = [ "--version" ];
   # doInstallCheck = true;
 
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd earbuds \
       --bash <($out/bin/earbuds --generate bash) \
