From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/96] python313Packages.aiomodernforms: fix async-timeout compat
Date: Wed, 05 Feb 2025 19:51:48 +0000
Message-ID: <379685.patch.7975a0077a6a@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/7975a0077a6a25e504072950a4d6e08b8b5085fd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiomodernforms/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/aiomodernforms/default.nix b/pkgs/development/python-modules/aiomodernforms/default.nix
index 97e7f60eadf5..103c2e9fad03 100644
--- a/pkgs/development/python-modules/aiomodernforms/default.nix
+++ b/pkgs/development/python-modules/aiomodernforms/default.nix
@@ -22,6 +22,12 @@ buildPythonPackage rec {
     hash = "sha256-Vx51WBjjNPIfLlwMnAuwHnGNljhnjKkU0tWB9M9rjsw=";
   };
 
+  postPatch = ''
+    substituteInPlace aiomodernforms/modernforms.py --replace-fail \
+      "with async_timeout.timeout(self._request_timeout):" \
+      "async with async_timeout.timeout(self._request_timeout):"
+  '';
+
   propagatedBuildInputs = [
     aiohttp
     backoff
