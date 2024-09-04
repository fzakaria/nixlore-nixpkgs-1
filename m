From: "Ganga Ram" <Ganga.Ram@tii.ae>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apparmorRulesFromClosure: include lib64
Date: Wed, 04 Sep 2024 13:31:31 +0000
Message-ID: <339543.patch.c796954f34cb@nixpkgs.nixlore.dev>
In-Reply-To: <339543@nixpkgs.nixlore.dev>
References: <339543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339543/commits/c796954f34cbb9943012d5029b99099b8bd9e20b
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include `lib64` directory also for libraries.

Signed-off-by: Ganga Ram <Ganga.Ram@tii.ae>
---
 pkgs/os-specific/linux/apparmor/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
index f70ba4c7aad1..844982c9d3ae 100644
--- a/pkgs/os-specific/linux/apparmor/default.nix
+++ b/pkgs/os-specific/linux/apparmor/default.nix
@@ -328,8 +328,10 @@ let
         # Note that not all libraries are prefixed with "lib",
         # eg. glibc-2.30/lib/ld-2.30.so
         "mr $path/lib/**.so*"
+        "mr $path/lib64/**.so*"
         # eg. glibc-2.30/lib/gconv/gconv-modules
         "r $path/lib/**"
+        "r $path/lib64/**"
       ]
     , name ? ""
     }: rootPaths: runCommand
