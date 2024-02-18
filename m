From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libgit2_*: Revert enable tests on older versions
Date: Sun, 18 Feb 2024 18:27:01 +0000
Message-ID: <289802.patch.12bf65447a9c@nixpkgs.nixlore.dev>
In-Reply-To: <289802@nixpkgs.nixlore.dev>
References: <289802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289802/commits/12bf65447a9c21bed01726f91f42e366031bf0b3
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fffe54bddcc enabled tests in the libgit2 package, affecting also
older expressions that do not support the solutions that were found.
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da5c8d5e0b37..9d0043d65b55 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21397,6 +21397,7 @@ with pkgs;
       rev = "v${version}";
       hash = "sha256-7atNkOBzX+nU1gtFQEaE+EF1L+eex+Ajhq2ocoJY920=";
     };
+    doCheck = false;
     patches = [];
   };
 
@@ -21408,6 +21409,7 @@ with pkgs;
       rev = "v${version}";
       hash = "sha256-KzBMwpqn6wUFhgB3KDclBS0BvZSVcasM5AG/y+L91xM=";
     };
+    doCheck = false;
     patches = [];
   };
 
