From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "check-meta: Expose checkValidity and add to all-packages"
Date: Thu, 23 Jan 2025 13:14:52 +0000
Message-ID: <376123.patch.bdde32b9798f@nixpkgs.nixlore.dev>
In-Reply-To: <376123@nixpkgs.nixlore.dev>
References: <376123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376123/commits/bdde32b9798f37afc5682bbc4f555934b25dbbb7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 2 +-
 pkgs/top-level/all-packages.nix    | 2 --
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index f5efd67782b5..502343f01fb3 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -517,4 +517,4 @@ let
         );
   };
 
-in { inherit assertValidity commonMeta checkValidity; }
+in { inherit assertValidity commonMeta; }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c93bf489ad31..c740e1a8bfa3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -213,8 +213,6 @@ with pkgs;
       }
     '');
 
-  checkMeta = callPackage ../stdenv/generic/check-meta.nix { };
-
   # addDriverRunpath is the preferred package name, as this enables
   # many more scenarios than just opengl now.
   anime-downloader = callPackage ../applications/video/anime-downloader { };
