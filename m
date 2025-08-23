From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cubiomes-viewer: add darwin support
Date: Sat, 23 Aug 2025 11:13:22 +0000
Message-ID: <424754.rc2295779535@nixpkgs.nixlore.dev>
In-Reply-To: <424754.patch.bf1b57c14066@nixpkgs.nixlore.dev>
References: <424754@nixpkgs.nixlore.dev> <424754.patch.bf1b57c14066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424754#discussion_r2295779535
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubiomes-viewer/package.nix b/pkgs/by-name/cu/cubiomes-viewer/package.nix
> @@ -2,20 +2,16 @@
> [...]
>    pname = "cubiomes-viewer";
>    version = "4.1.2";
>  
>    src = fetchFromGitHub {
>      owner = "Cubitect";
> -    repo = pname;
> -    rev = version;
> +    repo = finalAttrs.pname;

```suggestion
    repo = "cubiomes-viewer";
```
Making the repo source reference the package name is a discouraged pattern, see also https://github.com/NixOS/nixpkgs/issues/277994
