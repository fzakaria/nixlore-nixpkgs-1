From: "Jonathan Wilkins" <jonathan@wilkins.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] khal: no longer broken on Darwin
Date: Fri, 24 Nov 2023 10:35:32 +0000
Message-ID: <269607.patch.6224235f2b13@nixpkgs.nixlore.dev>
In-Reply-To: <269607@nixpkgs.nixlore.dev>
References: <269607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269607/commits/6224235f2b13ff9d8dbb834f4d78c633e7f230b9
X-GitHub-Login: evalexpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds for me on aarch64 Darwin, unsure about x86_64.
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
