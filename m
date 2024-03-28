From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: GNS3, problem with python
Date: Thu, 28 Mar 2024 22:02:52 +0000
Message-ID: <299447.c2026210197@nixpkgs.nixlore.dev>
In-Reply-To: <299447@nixpkgs.nixlore.dev>
References: <299447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299447#issuecomment-2026210197
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, thanks for reporting this issue! :)

After investigation, I think the reason of our failing gns3-server build is the upgrade of pytest to 8.x: https://github.com/nixos/nixpkgs/commit/92c34d01035c

```diff
diff --git a/pkgs/applications/networking/gns3/server.nix b/pkgs/applications/networking/gns3/server.nix
index ae792037e453..f9939000f744 100644
--- a/pkgs/applications/networking/gns3/server.nix
+++ b/pkgs/applications/networking/gns3/server.nix
@@ -66,7 +66,7 @@ python3.pkgs.buildPythonApplication {
   checkInputs = with python3.pkgs; [
     pytest-aiohttp
     pytest-rerunfailures
-    pytestCheckHook
+    (pytestCheckHook.override { pytest = pytest_7; })
   ];
 
   pytestFlagsArray = [
```

Looks like a resolution is to downgrade pytest to 7.x for gns3-server so that the build passes.

We can set the version while waiting for a patch upstream.
I'll create a PR with this temporary fix.
