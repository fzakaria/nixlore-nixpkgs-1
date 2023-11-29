From: "Jonathan Wilkins" <jonathan@wilkins.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] khal: no longer broken on Darwin
Date: Wed, 29 Nov 2023 06:14:22 +0000
Message-ID: <270833.patch.405e6ae2cb0f@nixpkgs.nixlore.dev>
In-Reply-To: <270833@nixpkgs.nixlore.dev>
References: <270833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270833/commits/405e6ae2cb0f5f81cb9151508a66103cbe094646
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds for me on aarch64 Darwin, unsure about x86_64.

(cherry picked from commit 6224235f2b13ff9d8dbb834f4d78c633e7f230b9)
---
 pkgs/applications/misc/khal/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/khal/default.nix b/pkgs/applications/misc/khal/default.nix
index a8de9a4ddec8..27bf5d1db267 100644
--- a/pkgs/applications/misc/khal/default.nix
+++ b/pkgs/applications/misc/khal/default.nix
@@ -86,6 +86,5 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "http://lostpackets.de/khal/";
     license = licenses.mit;
     maintainers = with maintainers; [ gebner ];
-    broken = stdenv.isDarwin;
   };
 }
