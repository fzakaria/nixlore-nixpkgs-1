From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefisettings: init at unstable-2024-02-20
Date: Wed, 21 Feb 2024 03:23:41 +0000
Message-ID: <290282.rc1496840930@nixpkgs.nixlore.dev>
In-Reply-To: <290282.patch.5227f0a1da0d@nixpkgs.nixlore.dev>
References: <290282@nixpkgs.nixlore.dev> <290282.patch.5227f0a1da0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290282#discussion_r1496840930
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ue/uefisettings/package.nix b/pkgs/by-name/ue/uefisettings/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "uefisettings";
> +    rev = "eae8b8b622b7ac3c572eeb3b3513ed623e272fcc";
> +    hash = "sha256-zLgrxYBj5bEMZRw5sKWqKuV3jQOJ6dnzbzpoqE0OhKs=";
> +  };
> +
> +  cargoHash = "sha256-FCQ/1E6SZyVOOAlpqyaDWEZx0y0Wk3Caosvr48VamAA=";
> +
> +  doCheck = false;

Would it be worth adding a comment similar to the PR's description with an example of why checks are disabled? I'm not sure what the conventions are in nixpkgs regarding adding that sort of context inline, so feel free to ignore.


```suggestion
  # Tests expect wide filesystem access, e.g.
  # https://github.com/linuxboot/uefisettings/blob/eae8b8b622b7ac3c572eeb3b3513ed623e272fcc/src/lib/hii/efivarfs.rs#L158
  doCheck = false;
```
