From: "ruro" <ruro.ruro@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python3Packages.torch remove duplicate from release-cuda
Date: Thu, 06 Feb 2025 06:37:31 +0000
Message-ID: <379768.patch.108123b38aa5@nixpkgs.nixlore.dev>
In-Reply-To: <379768@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768/commits/108123b38aa5042fd51d728688eff103d49682b7
X-GitHub-Login: ruro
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
