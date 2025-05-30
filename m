From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bird3: 3.1.2 -> 3.0.4
Date: Fri, 30 May 2025 13:11:39 +0000
Message-ID: <412339.patch.9bc344133b12@nixpkgs.nixlore.dev>
In-Reply-To: <412339@nixpkgs.nixlore.dev>
References: <412339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412339/commits/9bc344133b12e7fd248a92b3667355d871dc06b1
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downgrading again, as the "Assertion '!nacc && !nrej' failed" crashes
on the 3.1.x branch reported a month ago are still not fixed in the
latest release.

https://bird.network.cz/pipermail/bird-users/2025-May/018192.html
---
 pkgs/by-name/bi/bird3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bird3/package.nix b/pkgs/by-name/bi/bird3/package.nix
index 9a397106203d..b1fb337ef2a1 100644
--- a/pkgs/by-name/bi/bird3/package.nix
+++ b/pkgs/by-name/bi/bird3/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation rec {
   pname = "bird";
-  version = "3.1.2";
+  version = "3.0.4";
 
   src = fetchFromGitLab {
     domain = "gitlab.nic.cz";
     owner = "labs";
     repo = "bird";
     rev = "v${version}";
-    hash = "sha256-3Ms9yozF/Ox/kSP9rzKvkrA0VBPQb1VjtbEInl8/KZM=";
+    hash = "sha256-WNQ/y07PK8Ot9lVQK+qYzXHBtXiS8vwoyKD8i85ZPmM=";
   };
 
   nativeBuildInputs = [
