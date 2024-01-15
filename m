From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vdirsyncer
Date: Mon, 15 Jan 2024 11:24:31 +0000
Message-ID: <280970.c1891982895@nixpkgs.nixlore.dev>
In-Reply-To: <280970@nixpkgs.nixlore.dev>
References: <280970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280970#issuecomment-1891982895
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

haven't checked if the executable still works but at least it fixes the build.
```
diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
index 70446323f1d9..515c885221ec 100644
--- a/pkgs/development/python-modules/vdirsyncer/default.nix
+++ b/pkgs/development/python-modules/vdirsyncer/default.nix
@@ -38,6 +38,8 @@ buildPythonPackage rec {
 
   postPatch = ''
     sed -i -e '/--cov/d' -e '/--no-cov/d' pyproject.toml
+
+    substituteInPlace setup.py --replace '"aiostream>=0.4.3,<0.5.0",' '"aiostream>=0.4.3",'
   '';
 
   nativeBuildInputs = [
```
