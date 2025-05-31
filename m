From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory: 0.3.4 -> v1.1.0
Date: Sat, 31 May 2025 02:40:31 +0000
Message-ID: <403778.rc2117087815@nixpkgs.nixlore.dev>
In-Reply-To: <403778.patch.d48a686443ea@nixpkgs.nixlore.dev>
References: <403778@nixpkgs.nixlore.dev> <403778.patch.d48a686443ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403778#discussion_r2117087815
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ory/package.nix b/pkgs/by-name/or/ory/package.nix
> @@ -3,32 +3,38 @@
> [...]
> -  subPackages = [ "." ];
> -
>    env.CGO_ENABLED = 1;
>  
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/ory/cli/buildinfo.Version=${finalAttrs.version}"

```suggestion
    "-X github.com/ory/cli/buildinfo.Version=v${finalAttrs.version}"
```

does this work? Anywhere else that could be patched, or is there some environment variable we could set?
