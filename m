From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: add updateScript
Date: Sat, 21 Dec 2024 19:37:32 +0000
Message-ID: <367186.rc1894677349@nixpkgs.nixlore.dev>
In-Reply-To: <367186.patch.cb0f1fafa83d@nixpkgs.nixlore.dev>
References: <367186@nixpkgs.nixlore.dev> <367186.patch.cb0f1fafa83d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367186#discussion_r1894677349
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -10,6 +10,7 @@
>    llvmPackages,
>    musl,
>    xorg,
> +  nix-update-script,

Use gitUpdater

```nix
passthru.updateScript = gitUpdater { rev-prefix = "wrangler@"; };
```
