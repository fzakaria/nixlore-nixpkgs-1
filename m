From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] cosmic-store: Init vergen information
Date: Sat, 18 Jan 2025 19:15:47 +0000
Message-ID: <374868.patch.7f3d09ee01f3@nixpkgs.nixlore.dev>
In-Reply-To: <374868@nixpkgs.nixlore.dev>
References: <374868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374868/commits/7f3d09ee01f3d1c79681034a505bf23df9f26622
X-GitHub-Login: jrhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-store/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-store/package.nix b/pkgs/by-name/co/cosmic-store/package.nix
index 7c2b2cc0241a..f49198525edb 100644
--- a/pkgs/by-name/co/cosmic-store/package.nix
+++ b/pkgs/by-name/co/cosmic-store/package.nix
@@ -100,6 +100,9 @@ rustPlatform.buildRustPackage rec {
       }
   '';
 
+  env.VERGEN_GIT_COMMIT_DATE = "2025-01-13";
+  env.VERGEN_GIT_SHA = src.rev;
+
   passthru = {
     updateScript = nix-update-script { };
   };
