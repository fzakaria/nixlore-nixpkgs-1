From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jx: 2.1.155 -> 3.10.146
Date: Sat, 08 Jun 2024 11:01:29 +0000
Message-ID: <316368.rc1632024236@nixpkgs.nixlore.dev>
In-Reply-To: <316368.rc1631998116@nixpkgs.nixlore.dev>
References: <316368@nixpkgs.nixlore.dev> <316368.rc1631998116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316368#discussion_r1632024236
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/jx/default.nix b/pkgs/applications/networking/cluster/jx/default.nix
> @@ -1,49 +1,49 @@
> [...]
> +  env.COSIGN_EXPERIMENTAL = "true";
>  
>    ldflags = [
> -    "-s -w"
> -    "-X github.com/jenkins-x/jx/pkg/version.Version=${version}"
> -    "-X github.com/jenkins-x/jx/pkg/version.Revision=${src.rev}"
> -    "-X github.com/jenkins-x/jx/pkg/version.GitTreeState=clean"
> +    "-s"

I'm aware of these discussions. I'm a fan of the Go stripping, and I think ideally it would be set by `buildGoModule` automatically and just be dropped when `dontStrip = true`. I don't know much about what the nix stripping does/should do, but it isn't as good. For this concrete example:

With `-s`:

```
❯ file result/bin/jx 
result/bin/jx: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, stripped

❯ l result/bin/jx 
Permissions Size User Date Modified Name
.r-xr-xr-x   36M root  1 Jan  1970  result/bin/jx
```

Without `-s`:

```
❯ file result/bin/jx 
result/bin/jx: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, not stripped

❯ l result/bin/jx 
Permissions Size User Date Modified Name
.r-xr-xr-x   41M root  1 Jan  1970  result/bin/jx
```

So I'd like to keep that flag for now.
