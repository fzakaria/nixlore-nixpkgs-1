From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests-cc-wrapper: Ignore gcc aliases
Date: Fri, 18 Oct 2024 17:48:54 +0000
Message-ID: <349585.patch.8a874c4dc816@nixpkgs.nixlore.dev>
In-Reply-To: <349585@nixpkgs.nixlore.dev>
References: <349585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349585/commits/8a874c4dc816600e32850ea3d422de2f751d6749
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index b34add94830e..e300672ddcac 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -30,6 +30,8 @@ with pkgs;
         (filter (lib.hasPrefix "gcc"))
         (filter (lib.hasSuffix "Stdenv"))
         (filter (n: n != "gccCrossLibcStdenv"))
+        (filter (n: n != "gcc49Stdenv"))
+        (filter (n: n != "gcc6Stdenv"))
       ] ++ lib.optionals (!(
         (stdenv.buildPlatform.isLinux && stdenv.buildPlatform.isx86_64) &&
         (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64)
