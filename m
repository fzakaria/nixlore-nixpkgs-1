From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: disable pamSupport on darwin
Date: Tue, 16 Jul 2024 18:12:51 +0000
Message-ID: <327705.rc1679844888@nixpkgs.nixlore.dev>
In-Reply-To: <327705.patch.2802d73beeb2@nixpkgs.nixlore.dev>
References: <327705@nixpkgs.nixlore.dev> <327705.patch.2802d73beeb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327705#discussion_r1679844888
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea/package.nix b/pkgs/by-name/gi/gitea/package.nix
> @@ -20,6 +20,7 @@
>  }:
>  
>  let
> +  pamSupport = if stdenv.isDarwin then false else pamSupport;

```suggestion
```

we should probably change line 14, i.e. replace
```nix
, pamSupport ? true
```
to
```nix
, pamSupport ? stdenv.hostPlatform.isLinux
```
