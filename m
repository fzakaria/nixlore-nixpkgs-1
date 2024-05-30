From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/meta: Mention --version as a good usecase for installCheckPhase
Date: Thu, 30 May 2024 12:30:41 +0000
Message-ID: <315616.rc1620626164@nixpkgs.nixlore.dev>
In-Reply-To: <315616.patch.0aa9043370cc@nixpkgs.nixlore.dev>
References: <315616@nixpkgs.nixlore.dev> <315616.patch.0aa9043370cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315616#discussion_r1620626164
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -125,17 +125,38 @@ $ cd path/to/nixpkgs
> [...]
> +  pname = "git";
> +  version = "...";
> +  # ...
> +
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    echo checking if git --version spits ${finalAttrs.version}

```suggestion
    echo checking if 'git --version' mentions ${finalAttrs.version}
```
