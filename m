From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] task-master-ai: add missing dependency
Date: Sat, 21 Jun 2025 16:22:45 +0000
Message-ID: <418542.rc2160076701@nixpkgs.nixlore.dev>
In-Reply-To: <418542.rc2160069178@nixpkgs.nixlore.dev>
References: <418542@nixpkgs.nixlore.dev> <418542.rc2160069178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418542#discussion_r2160076701
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/task-master-ai/package.nix b/pkgs/by-name/ta/task-master-ai/package.nix
> @@ -19,6 +21,15 @@ buildNpmPackage (finalAttrs: {
> [...]
>  
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/task-master \
> +      --prefix PATH : "${lib.makeBinPath [ nodejs ]}"

At the current commit of the PR

I build using this command

```sh
nix-build -A task-master-ai
/nix/store/1yanfk43g6y6y0i99rdmgc9h5hl315w3-task-master-ai-0.16.1
```

When i execute, it works

```sh
 ./result/bin/task-master init
```

---

I tried to apply your suggestions

https://github.com/NixOS/nixpkgs/commit/e711ea6470de3156c07ce80ab59b5b5f2a1d59e3

I rebuild

```sh
nix-build -A task-master-ai
/nix/store/jw231m1mg7gjpq0wh1m2xanl6b0rpnm5-task-master-ai-0.16.1
```

When i execute, the error came back

```sh
 ./result/bin/task-master init
Error: spawn node ENOENT
```

What did i do wrong ?
