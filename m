From: "Zebreus" <zebreus@zebre.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] Add buildDenoApplication to all-packages
Date: Wed, 10 Jul 2024 02:53:47 +0000
Message-ID: <326003.patch.8f1005f72954@nixpkgs.nixlore.dev>
In-Reply-To: <326003@nixpkgs.nixlore.dev>
References: <326003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326003/commits/8f1005f72954fb7cd118214399669eb61e51ada6
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 457cae8e28b2..8d375622d14d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7139,6 +7139,9 @@ with pkgs;
 
   deno = callPackage ../development/web/deno { };
 
+  buildDenoApplication = callPackage ../build-support/deno/buildDenoApplication.nix { };
+  fetchDenoDeps = callPackage ../build-support/deno/fetchDenoDeps.nix { };
+
   deqp-runner = callPackage ../tools/graphics/deqp-runner { };
 
   detox = callPackage ../tools/misc/detox { };
