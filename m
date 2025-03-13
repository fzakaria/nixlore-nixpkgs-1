From: "ruro" <ruro.ruro@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python3Packages.torch remove duplicate from release-cuda
Date: Thu, 13 Mar 2025 03:19:37 +0000
Message-ID: <389421.patch.4e4d1998875b@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/4e4d1998875b38c30d25113cc8cd0c16d700b08e
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both `pytorch` and `torch` refer to the same package, but only the
second one is the canonical name.

The canonical `torch` name is already mentioned once a bit lower in the
file.
---
 pkgs/top-level/release-cuda.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index a33d799cf145..6f49fde4bbb9 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -140,7 +140,6 @@ let
         pymc = linux;
         pyrealsense2WithCuda = linux;
         pytorch-lightning = linux;
-        pytorch = linux;
         scikitimage = linux;
         scikit-learn = linux; # Only affected by MKL?
         scipy = linux; # Only affected by MKL?
