From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcbuild: const can't desctruct. fix build
Date: Wed, 20 Nov 2024 07:01:11 +0000
Message-ID: <357484.patch.67439e92dd9e@nixpkgs.nixlore.dev>
In-Reply-To: <357484@nixpkgs.nixlore.dev>
References: <357484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357484/commits/67439e92dd9e936d334b82f692c6840afebc557d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build failed on clang-19
fixes 82a00b78e4e5b17f163cb9d4587ddd0b12504820

(cherry picked from commit ab5898375927bd0b63403d35b41c76fb5c49f210)
---
 .../xc/xcbuild/patches/Use-system-toolchain-for-usr-bin.patch   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xc/xcbuild/patches/Use-system-toolchain-for-usr-bin.patch b/pkgs/by-name/xc/xcbuild/patches/Use-system-toolchain-for-usr-bin.patch
index f1b5a38fbcf0..d617b4206c1b 100644
--- a/pkgs/by-name/xc/xcbuild/patches/Use-system-toolchain-for-usr-bin.patch
+++ b/pkgs/by-name/xc/xcbuild/patches/Use-system-toolchain-for-usr-bin.patch
@@ -12,7 +12,7 @@ diff -Naur a/Libraries/xcsdk/Tools/xcrun.cpp b/Libraries/xcsdk/Tools/xcrun.cpp
  using libutil::FSUtil;
  
 +namespace {
-+  const std::vector<const std::string> kSystemDeveloperDirs = {
++  const std::vector<std::string> kSystemDeveloperDirs = {
 +    "/private/var/select/developer_dir",
 +    "/private/var/db/xcode_select_link"
 +  };
