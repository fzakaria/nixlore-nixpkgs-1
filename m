From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kconf: refactor
Date: Thu, 03 Oct 2024 17:07:27 +0000
Message-ID: <345495.rc1786563895@nixpkgs.nixlore.dev>
In-Reply-To: <345495.patch.84baefda97b8@nixpkgs.nixlore.dev>
References: <345495@nixpkgs.nixlore.dev> <345495.patch.84baefda97b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345495#discussion_r1786563895
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kconf/package.nix b/pkgs/by-name/kc/kconf/package.nix
> @@ -14,14 +17,25 @@ buildGoModule rec {
> [...]
> +    "-s"
> +    "-w"
> +    "-X github.com/particledecay/kconf/build.Version=${version}"
>    ];
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
