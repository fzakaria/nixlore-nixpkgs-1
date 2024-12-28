From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/65] swift: source darwin-sdk-setup.bash
Date: Sat, 28 Dec 2024 23:18:47 +0000
Message-ID: <368949.patch.c578c48b7f0b@nixpkgs.nixlore.dev>
In-Reply-To: <368949@nixpkgs.nixlore.dev>
References: <368949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368949/commits/c578c48b7f0bdecaf6c6eb6cef4678f2223b29a9
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes builds using xcbuild that redefine SDKROOT in the xcbuild wrapper.
SDKROOT will be set using the same logic that other wrappers use.
---
 pkgs/development/compilers/swift/wrapper/wrapper.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/swift/wrapper/wrapper.sh b/pkgs/development/compilers/swift/wrapper/wrapper.sh
index 3079bb182b1a..bb9c07a5b444 100644
--- a/pkgs/development/compilers/swift/wrapper/wrapper.sh
+++ b/pkgs/development/compilers/swift/wrapper/wrapper.sh
@@ -12,6 +12,8 @@ cc_wrapper="${NIX_CC:-@default_cc_wrapper@}"
 
 source $cc_wrapper/nix-support/utils.bash
 
+source $cc_wrapper/nix-support/darwin-sdk-setup.bash
+
 expandResponseParams "$@"
 
 # Check if we should wrap this Swift invocation at all, and how. Specifically,
