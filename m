From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] python312Packages.python-octaviaclient: migrate to pythonRelaxDepsHook
Date: Fri, 21 Feb 2025 17:05:11 +0000
Message-ID: <383991.patch.61b29bc3ab94@nixpkgs.nixlore.dev>
In-Reply-To: <383991@nixpkgs.nixlore.dev>
References: <383991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383991/commits/61b29bc3ab94d281b5589a3e033a99f003df23e3
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-octaviaclient/default.nix        | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-octaviaclient/default.nix b/pkgs/development/python-modules/python-octaviaclient/default.nix
index bbd3b5f4d02a..a0c03c4c881b 100644
--- a/pkgs/development/python-modules/python-octaviaclient/default.nix
+++ b/pkgs/development/python-modules/python-octaviaclient/default.nix
@@ -38,11 +38,8 @@ buildPythonPackage rec {
     hash = "sha256-cXReOIfgC5Fx5gT0vF/pV7QwEuC2YfnW4OE+m7nqr20=";
   };
 
-  postPatch = ''
-    # somehow python-neutronclient cannot be found despite it being supplied
-    substituteInPlace requirements.txt \
-      --replace-fail "python-neutronclient>=6.7.0" ""
-  '';
+  # somehow python-neutronclient cannot be found despite it being supplied
+  pythonRemoveDeps = [ "python-neutronclient" ];
 
   build-system = [
     setuptools
