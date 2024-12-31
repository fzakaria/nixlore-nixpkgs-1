From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python312Packages.music-assistant-client: fix version, relax deps
Date: Tue, 31 Dec 2024 14:09:36 +0000
Message-ID: <369680.patch.08cddd18fcad@nixpkgs.nixlore.dev>
In-Reply-To: <369680@nixpkgs.nixlore.dev>
References: <369680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369680/commits/08cddd18fcaddc500cf41fa7a4d606beb0bb4170
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/music-assistant-client/default.nix      | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/music-assistant-client/default.nix b/pkgs/development/python-modules/music-assistant-client/default.nix
index e7fbccced448..a8bf7e2beb41 100644
--- a/pkgs/development/python-modules/music-assistant-client/default.nix
+++ b/pkgs/development/python-modules/music-assistant-client/default.nix
@@ -25,8 +25,15 @@ buildPythonPackage rec {
     hash = "sha256-QE2PQeXCAq7+iMomCZK+UmrPUApJxwKi/pzCaLJVS/4=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "0.0.0" "${version}"
+  '';
+
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [ "music-assistant-models" ];
+
   dependencies = [
     aiohttp
     music-assistant-models
