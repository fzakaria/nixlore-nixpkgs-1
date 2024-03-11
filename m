From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add patchAntBuildfilesHook and use (almost) treewide
Date: Mon, 11 Mar 2024 14:49:21 +0000
Message-ID: <294516.c1988622970@nixpkgs.nixlore.dev>
In-Reply-To: <294516@nixpkgs.nixlore.dev>
References: <294516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516#issuecomment-1988622970
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, setup-hooks are very easy to write. In your case you'd have a script file like:
>
> ```shell
> # setup-hook.sh
> patchBuildXmlModTime() {
>   # Fix jar timestamps for reproducibility
>   substituteInPlace ${buildXmlFiles-build.xml} \
>     --replace-fail '<jar ' '<jar modificationtime="0" '
> }
> 
> postPatchHooks+=(patchBuildXmlModTime)
> ```
>
> then you'd wrap it with some nix using something like
>
> ```nix
> makeSetupHook {
>   name = "patchJavaModTimeHook";
> } ./setup-hook
> ```
I think that if we were to create a `setupHook`, we should probably use something like `xmlstarlet`, which is much more robust than a simple text-replace script.

Example:
```sh
xmlstarlet ed -L -a //jar -t attr -n modificationtime -v 0 build.xml
```
