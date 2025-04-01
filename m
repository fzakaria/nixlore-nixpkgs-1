From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/72] Fix mac build with llvm 19 (#45)
Date: Tue, 01 Apr 2025 12:37:22 +0000
Message-ID: <395161.patch.33b5755cdd80@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/33b5755cdd80502693eca994e1b35bd47fd88918
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to bump min macos version
---
 .github/workflows/build.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index c9c1c0097ba4..c5be81f3b55c 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -84,7 +84,7 @@ jobs:
           brew install macfuse
           # Hack to properly target the os libcxx dynlib
           sed -i '' '/^#define _LIBCPP_HAS_NO_VENDOR_AVAILABILITY_ANNOTATIONS/d' "$(brew --prefix llvm)"/include/c++/v1/__config_site
-          echo "CXXFLAGS=-mmacos-version-min=13.3" >> $GITHUB_ENV
+          echo "CXXFLAGS=-mmacos-version-min=13.4" >> $GITHUB_ENV
         shell: bash
         if: matrix.platform == 'macos-13' || matrix.platform == 'macos-14'
 
