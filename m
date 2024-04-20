From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndi: 5.6.0 -> 5.6.1
Date: Sat, 20 Apr 2024 03:04:44 +0000
Message-ID: <305112.c2067527076@nixpkgs.nixlore.dev>
In-Reply-To: <305112@nixpkgs.nixlore.dev>
References: <305112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305112#issuecomment-2067527076
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 305112` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 2 packages failed to build:
> 
>     * ndi
> 
>     * obs-studio-plugins.obs-ndi
> 
> 
> EDIT: **approved** by mistake. Looks like these packages are failing to build.

![image](https://github.com/NixOS/nixpkgs/assets/46527539/e1c8c6c3-77e4-4a40-90be-ab00b46198b6)
NDI is not an open source software, you need to get source tarball manually.
You can get a download link from [here](https://ndi.video/ndi-sdk/) and add the tarball to nix by:
```bash
nix-prefetch-url https://link.to/Install_NDI_SDK_v5_Linux.tar.gz
```
Then `nixpkgs-review` can build NDI successfully as well as packages depend on it.


Result of `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` run on x86_64-linux:
```
2 packages built:
ndi obs-studio-plugins.obs-ndi
```
