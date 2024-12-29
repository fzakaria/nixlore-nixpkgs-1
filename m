From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: open-interpreter
Date: Sun, 29 Dec 2024 09:42:52 +0000
Message-ID: <369036.c2564668333@nixpkgs.nixlore.dev>
In-Reply-To: <369036@nixpkgs.nixlore.dev>
References: <369036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369036#issuecomment-2564668333
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

probably just need to add `tiktoken` to the `pythonRelaxDeps` array in `pkgs/development/python-modules/open-interpreter`

untested.diff
```diff
diff --git a/pkgs/development/python-modules/open-interpreter/default.nix b/pkgs/development/python-modules/open-interpreter/default.nix
index d771128a7903..faa79c1ac59a 100644
--- a/pkgs/development/python-modules/open-interpreter/default.nix
+++ b/pkgs/development/python-modules/open-interpreter/default.nix
@@ -51,6 +51,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "google-generativeai"
+    "tiktoken"
     "psutil"
     "pynput"
     "yaspin"

```
feel free to test and open a PR
