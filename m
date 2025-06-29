From: "Ilya Grigoriev" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unicode-paracode: 2.9 -> 3.2-1
Date: Sun, 29 Jun 2025 00:05:15 +0000
Message-ID: <420887.patch.486c159baea5@nixpkgs.nixlore.dev>
In-Reply-To: <420887@nixpkgs.nixlore.dev>
References: <420887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420887/commits/486c159baea51278e650264595aec2356a26df70
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/419447

As the text in the following commit revealed, the `substituteInPlace`
no longer worked with the new version of `unicode-paracode`. So,
the fixup had to be reworked as well. See also
https://github.com/NixOS/nixpkgs/pull/420887#issuecomment-3016558175

Unfortunately, the latest release is not tagged in the upstream repo,
so I picked the commit based on the changelog update. See also
https://github.com/garabik/unicode/issues/27
---
 pkgs/by-name/un/unicode-paracode/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/un/unicode-paracode/package.nix b/pkgs/by-name/un/unicode-paracode/package.nix
index 2b3ac152a4ce..b41f013b4adb 100644
--- a/pkgs/by-name/un/unicode-paracode/package.nix
+++ b/pkgs/by-name/un/unicode-paracode/package.nix
@@ -9,14 +9,15 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "unicode";
-  version = "2.9";
+  version = "3.2"; # From `debian/changelog` in the repo
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "garabik";
     repo = "unicode";
-    rev = "v${version}";
-    sha256 = "sha256-FHAlZ5HID/FE9+YR7Dmc3Uh7E16QKORoD8g9jgTeQdY=";
+    # TODO: Change back to "v${version}" after https://github.com/garabik/unicode/issues/27 is fixed.
+    rev = "fa4fa6118d68c693ee14b97df6bf12d2fdbb37df";
+    sha256 = "sha256-wgPJKzblwntRRD2062TPEth28KDycVqWheMTz0v5BVE=";
   };
 
   ucdtxt = fetchurl {
@@ -29,8 +30,11 @@ python3Packages.buildPythonApplication rec {
   build-system = with python3Packages; [ setuptools ];
 
   postFixup = ''
+    mkdir -p "$out/share/unicode"
+    ln -s "$ucdtxt" "$out/share/unicode/UnicodeData.txt"
+    # We want to keep /usr/share/unicode in the list for the Unihan files
     substituteInPlace "$out/bin/.unicode-wrapped" \
-      --replace-fail "/usr/share/unicode/UnicodeData.txt" "$ucdtxt"
+      --replace-fail "'/usr/share/unicode', " "'$out/share/unicode', '/usr/share/unicode', "
   '';
 
   postInstall = ''
