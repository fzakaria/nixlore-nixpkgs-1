From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coost: 3.0.0 -> 3.0.2, migrate to by-name
Date: Fri, 10 May 2024 05:02:15 +0000
Message-ID: <310221.rc1596257377@nixpkgs.nixlore.dev>
In-Reply-To: <310221.rc1596250588@nixpkgs.nixlore.dev>
References: <310221@nixpkgs.nixlore.dev> <310221.rc1596250588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310221#discussion_r1596257377
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coost/package.nix b/pkgs/by-name/co/coost/package.nix
> @@ -10,15 +10,15 @@
> [...]
> +  version = "3.0.2";
>  
>    src = fetchFromGitHub {
>      owner = "idealvin";
> -    repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-qpJh1yl0lYYszNHGo5Jkbzal2hnVzg7UUxiyg/Grva8=";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "coost";
```

`repo = pname;` is an antipattern, and `repo = finalAttrs.pname;` is simply incorrect
