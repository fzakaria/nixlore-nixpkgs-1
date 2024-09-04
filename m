From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkMeta: Expose checkValidity and add to all-packages
Date: Wed, 04 Sep 2024 17:51:51 +0000
Message-ID: <339597.patch.ca0bd35097d7@nixpkgs.nixlore.dev>
In-Reply-To: <339597@nixpkgs.nixlore.dev>
References: <339597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339597/commits/ca0bd35097d7b7346a773d3349134b94aeb9f5d5
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 2 +-
 pkgs/top-level/all-packages.nix    | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 502343f01fb3..f5efd67782b5 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -517,4 +517,4 @@ let
         );
   };
 
-in { inherit assertValidity commonMeta; }
+in { inherit assertValidity commonMeta checkValidity; }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 804ab2b4ac35..25d49407ef1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -226,6 +226,8 @@ with pkgs;
       }
     '');
 
+  checkMeta = callPackage ../stdenv/generic/check-meta.nix { };
+
   # addDriverRunpath is the preferred package name, as this enables
   # many more scenarios than just opengl now.
   addDriverRunpath = callPackage ../build-support/add-driver-runpath { };
