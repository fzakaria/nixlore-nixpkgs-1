From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb_0: drop
Date: Tue, 17 Jun 2025 23:16:18 +0000
Message-ID: <416834.rc2153315104@nixpkgs.nixlore.dev>
In-Reply-To: <416834.patch.a85939ba3b47@nixpkgs.nixlore.dev>
References: <416834@nixpkgs.nixlore.dev> <416834.patch.a85939ba3b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416834#discussion_r2153315104
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
> @@ -27,7 +27,7 @@ python3Packages.buildPythonApplication rec {
>    dependencies =
>      with python3Packages;
>      [
> -      chromadb_0
> +      chromadb

This causes a build failure.
```
vectorcode> Successfully built vectorcode-0.6.10-py3-none-any.whl
vectorcode> Finished creating a wheel...
vectorcode> Finished executing pypaBuildPhase
vectorcode> Running phase: pythonRuntimeDepsCheckHook
vectorcode> Executing pythonRuntimeDepsCheck
vectorcode> Checking runtime dependencies for vectorcode-0.6.10-py3-none-any.whl
vectorcode>   - chromadb<=0.6.3 not satisfied by version 1.0.12
error: builder for '/nix/store/591i8lhlrb3wrjz3vjsbwm2fz4ax7dpx-vectorcode-0.6.10.drv' failed with exit code 1;
```
If the package's [version ranges](https://github.com/Davidyz/VectorCode/blob/0.6.10/pyproject.toml#L7) are just overzealous, we can use [`pythonRelaxDepsHook`](https://nixos.org/manual/nixpkgs/unstable/#using-pythonrelaxdepshook) to resolve the issue.
