From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] min-ed-launcher: init at 0.11.3
Date: Fri, 28 Mar 2025 07:41:10 +0000
Message-ID: <386645.rc2018074741@nixpkgs.nixlore.dev>
In-Reply-To: <386645.rc2017670931@nixpkgs.nixlore.dev>
References: <386645@nixpkgs.nixlore.dev> <386645.rc2017670931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386645#discussion_r2018074741
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/min-ed-launcher/package.nix b/pkgs/by-name/mi/min-ed-launcher/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +    leaveDotGit = true;
> +  };
> +
> +  projectFile = "MinEdLauncher.sln";
> +  nugetDeps = ./deps.json;
> +  buildInputs = [
> +    git

It needs `git` during the build as it tries to get the current commit.

Build log
```
       > Executing dotnetBuildHook
       >   /build/MSBuildTempnixbld/tmp4e7f10624a1f42efbc5d712aeaa8b0fc.exec.cmd: line 2: git: command not found
       > /build/source/src/Directory.Build.props(6,9): error MSB3073: The command "git describe --long --always --dirty --exclude=* --abbrev=8" exited with code 127. [/build/source/src/MinEdLauncher/MinEdLauncher.fsproj]
       >
       > Build FAILED.
       >
       > /build/source/src/Directory.Build.props(6,9): error MSB3073: The command "git describe --long --always --dirty --exclude=* --abbrev=8" exited with code 127. [/build/source/src/MinEdLauncher/MinEdLauncher.fsproj]
       >     0 Warning(s)
       >     1 Error(s)
```
It saves it as it's version.

Screenshot
![image](https://github.com/user-attachments/assets/39464fb9-cfa5-4d1a-bccd-c8a0af2bcb6c)
