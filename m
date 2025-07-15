From: "Ahmed Ashraf" <71288979+pxlman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] xfox: separate propagatedBuildInputs to build-system and dependencies
Date: Tue, 15 Jul 2025 18:28:17 +0000
Message-ID: <425528.patch.55adf267f973@nixpkgs.nixlore.dev>
In-Reply-To: <425528@nixpkgs.nixlore.dev>
References: <425528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425528/commits/55adf267f973419459e2b4eabc7cdf35f6751d67
X-GitHub-Login: pxlman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/xf/xfox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfox/package.nix b/pkgs/by-name/xf/xfox/package.nix
index 5ef66e8ed2cd..36c10f6ea5fa 100644
--- a/pkgs/by-name/xf/xfox/package.nix
+++ b/pkgs/by-name/xf/xfox/package.nix
@@ -13,10 +13,10 @@ python3Packages.buildPythonApplication rec {
     tag = "v${version}";
     hash = "sha256-gbcJ02ZaPqiCo0VHnVOYzrWR00dQXgKavFTgP+6rS34=";
   };
-  propagatedBuildInputs = [
+  build-system = [ python3Packages.setuptools ];
+  dependencies = [
     python3Packages.evdev
     python3Packages.libevdev
-    python3Packages.setuptools
   ];
   postPatch = ''
     substituteInPlace setup.py --replace-fail "evdev-binary" "evdev"
