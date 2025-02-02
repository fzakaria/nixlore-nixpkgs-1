From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: use `writableTmpDirAsHomeHook`
Date: Sun, 02 Feb 2025 20:21:49 +0000
Message-ID: <378110.rc1938571753@nixpkgs.nixlore.dev>
In-Reply-To: <378110.rc1938520746@nixpkgs.nixlore.dev>
References: <378110@nixpkgs.nixlore.dev> <378110.rc1938520746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378110#discussion_r1938571753
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apx/package.nix b/pkgs/by-name/ap/apx/package.nix
> @@ -26,6 +27,10 @@ buildGoModule rec {
>      podman
>    ];
>  
> +  nativeCheckInputs = [
> +    writableTmpDirAsHomeHook
> +  ];

@NickCao told me how setup hooks work and why this issue happens only for go packages here.  Thank you, @NickCao .

The following patch fixes it:

```diff
-addEnvHooks "$targetOffset" writableTmpDirAsHome
+addEnvHooks "$hostOffset" writableTmpDirAsHome
```

Here is the explanation.  Assume `writableTmpDirAsHomeHook` is added to `nativeBuildInputs` (or `nativeCheckInputs`).  If `hostOffset` is used, the bash function `writableTmpDirAsHome` is run against each dependency in `depsBuildBuild depsBuildHost(nativeBuildInputs) depsBuildTarget`.  If `targetOffset` is used, it is run against each dependency in `depsHostHost depsHostTarget(buildInputs)`.  Go packages usually have no dependencies in `depsHostHost depsHostTarget(buildInputs)`, so the bash function `writableTmpDirAsHome` is never run and we observe this issue.  Since we assume `writableTmpDirAsHomeHook` is added to `nativeBuildInputs`, there is at least one dependency (the hook itself) in `depsBuildBuild depsBuildHost(nativeBuildInputs) depsBuildTarget`.  As a result, the bash function `writableTmpDirAsHome` will always run when `hostOffset` is used.

The implementation of [addEnvHooks](https://github.com/NixOS/nixpkgs/blob/a56d937af490e2af70428c6865ce22143a034d51/pkgs/stdenv/generic/setup.sh#L612-L636) may be helpful.
