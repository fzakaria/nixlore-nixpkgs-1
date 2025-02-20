From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eigenrand: skip test_mv
Date: Thu, 20 Feb 2025 15:55:24 +0000
Message-ID: <383685.patch.60abacf4dc5d@nixpkgs.nixlore.dev>
In-Reply-To: <383685@nixpkgs.nixlore.dev>
References: <383685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383685/commits/60abacf4dc5deeb2233a475fb2d8f658533ebde3
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigenrand/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ei/eigenrand/package.nix b/pkgs/by-name/ei/eigenrand/package.nix
index d3014ff9d75f..954c1fa296c2 100644
--- a/pkgs/by-name/ei/eigenrand/package.nix
+++ b/pkgs/by-name/ei/eigenrand/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace CMakeLists.txt --replace-fail \
       "FetchContent_MakeAvailable(googletest)" \
       "add_subdirectory(${gtest.src} googletest SYSTEM)"
+
+    # broken by https://gitlab.com/libeigen/eigen/-/merge_requests/688
+    # ref. https://github.com/NixOS/nixpkgs/pull/364362
+    rm test/test_mv.cpp
   '';
 
   postInstall = ''
