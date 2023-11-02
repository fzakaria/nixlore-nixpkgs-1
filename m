From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim: fix issues with package
Date: Thu, 02 Nov 2023 15:59:41 +0000
Message-ID: <264411.rc1380383396@nixpkgs.nixlore.dev>
In-Reply-To: <264411.patch.758e0ef541aa@nixpkgs.nixlore.dev>
References: <264411@nixpkgs.nixlore.dev> <264411.patch.758e0ef541aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264411#discussion_r1380383396
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1953,7 +1953,9 @@ with pkgs;
>  
>    node-glob = callPackage ../tools/misc/node-glob { };
>  
> -  nominatim = callPackage ../servers/nominatim { };
> +  nominatim = callPackage ../servers/nominatim {
> +    postgresql = pkgs.postgresql_12;

```suggestion
    postgresql = postgresql_12;
```

LGTM otherwise.
