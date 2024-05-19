From: "bchmnn" <bchmnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isisdl: init at 1.3.20
Date: Sun, 19 May 2024 08:51:37 +0000
Message-ID: <312629.rc1605983574@nixpkgs.nixlore.dev>
In-Reply-To: <312629.rc1605911966@nixpkgs.nixlore.dev>
References: <312629@nixpkgs.nixlore.dev> <312629.rc1605911966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312629#discussion_r1605983574
X-GitHub-Login: bchmnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isisdl/package.nix b/pkgs/by-name/is/isisdl/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "1.3.20";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-s0vGCJVSa6hf6/sIhzmaxpziP4izoRwcZfxvm//5inY=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [

When applying your suggested change, `nix-build -A isisdl` leads to the following error:
```
Checking runtime dependencies for isisdl-1.3.20-py3-none-any.whl
  - cryptography~=38.0.4 not satisfied by version 42.0.5
  - requests~=2.28.1 not satisfied by version 2.31.0
  - packaging~=22.0 not satisfied by version 24.0
  - distro~=1.8.0 not satisfied by version 1.9.0
error: builder for '/nix/store/j0djw6zd8zzhg27n03qcxnkdmrmvhiz2-isisdl-1.3.20.drv' failed with exit code 1;
       last 10 log lines:
       > Successfully built isisdl-1.3.20-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for isisdl-1.3.20-py3-none-any.whl
       >   - cryptography~=38.0.4 not satisfied by version 42.0.5
       >   - requests~=2.28.1 not satisfied by version 2.31.0
       >   - packaging~=22.0 not satisfied by version 24.0
       >   - distro~=1.8.0 not satisfied by version 1.9.0
```
This error only occurs when setting `pyproject = true`. Without that setting, everything builds fine. Unfortunately, I lack deeper knowledge of packaging. Could you help me out here?

---

**Git diff**
```diff
diff --git a/pkgs/by-name/is/isisdl/package.nix b/pkgs/by-name/is/isisdl/package.nix
index 58589fa2d901..97d825533c3d 100644
--- a/pkgs/by-name/is/isisdl/package.nix
+++ b/pkgs/by-name/is/isisdl/package.nix
@@ -7,13 +7,15 @@
 python3Packages.buildPythonApplication rec {
   pname = "isisdl";
   version = "1.3.20";
+  pyproject = true;

   src = fetchPypi {
     inherit pname version;
     hash = "sha256-s0vGCJVSa6hf6/sIhzmaxpziP4izoRwcZfxvm//5inY=";
   };

-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
+    setuptools
     cryptography
     requests
     pyyaml
```
