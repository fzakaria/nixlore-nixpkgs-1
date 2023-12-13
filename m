From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Wed, 13 Dec 2023 21:30:48 +0000
Message-ID: <271885.rc1425905574@nixpkgs.nixlore.dev>
In-Reply-To: <271885.patch.8c335258bdb9@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev> <271885.patch.8c335258bdb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#discussion_r1425905574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3377,6 +3377,8 @@ with pkgs;
>  
>    authelia = callPackage ../servers/authelia { };
>  
> +  authentik-outposts = recurseIntoAttrs (callPackage ../by-name/au/authentik/outposts.nix { });

```suggestion
  authentik-outposts = recurseIntoAttrs (callPackages ../by-name/au/authentik/outposts.nix { });
```
otherwise overrides don't work
