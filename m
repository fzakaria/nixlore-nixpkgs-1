From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tigervnc: 1.14.0 -> 1.15.0, also use `tag` / `hash` / `finalAttrs`
Date: Thu, 22 May 2025 00:08:28 +0000
Message-ID: <409035.rc2101382342@nixpkgs.nixlore.dev>
In-Reply-To: <409035.patch.a9d30eba6722@nixpkgs.nixlore.dev>
References: <409035@nixpkgs.nixlore.dev> <409035.patch.a9d30eba6722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409035#discussion_r2101382342
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
> @@ -25,25 +24,17 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "TigerVNC";
>      repo = "tigervnc";
> -    rev = "v${version}";
> -    sha256 = "sha256-TgVV/4MRsQHYKpDf9L5eHMLVpdwvNy1KPDIe7xMlQ9o=";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-ZuuvRJe/lAqULWObPxGHVJrDPCTK4IVSqX0K1rWOctw=";

```suggestion
    hash = "sha256-ZuuvRJe/lAqULWObPxGHVJrDPCTK4IVSqX0K1rWOctw=";
```

if we're already modernizing here
