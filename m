From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngn-k: unstable-2022-11-28 -> unstable-2024-06-28
Date: Fri, 03 Jan 2025 08:57:52 +0000
Message-ID: <363315.rc1901582410@nixpkgs.nixlore.dev>
In-Reply-To: <363315.patch.ddddfdc0591d@nixpkgs.nixlore.dev>
References: <363315@nixpkgs.nixlore.dev> <363315.patch.ddddfdc0591d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363315#discussion_r1901582410
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
> @@ -3,44 +3,35 @@
> [...]
>  
>    postPatch = ''
> -    patchShebangs --build a19/a.sh a20/a.sh a21/a.sh dy/a.sh e/a.sh
> -
>      # don't use hardcoded /bin/sh
> -    for f in repl.k repl-bg.k m.c;do
> -      substituteInPlace "$f" --replace "/bin/sh" "${runtimeShell}"
> +    for f in repl.k m.c;do

```suggestion
    for f in repl.k m.c; do
```
