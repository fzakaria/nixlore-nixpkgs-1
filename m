From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpkg: 1.22.6 -> 1.22.10
Date: Wed, 31 Jul 2024 09:52:58 +0000
Message-ID: <330806.rc1698237870@nixpkgs.nixlore.dev>
In-Reply-To: <330806@nixpkgs.nixlore.dev>
References: <330806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330806#discussion_r1698237870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38526,7 +38526,9 @@ with pkgs;
>  
>    eiciel = callPackage ../tools/filesystems/eiciel { };
>  
> -  dpkg = callPackage ../tools/package-management/dpkg { };
> +  dpkg = callPackage ../tools/package-management/dpkg {
> +    inherit (darwin.apple_sdk.frameworks) CoreServices;
> +  };

```suggestion
  dpkg = callPackage ../tools/package-management/dpkg { };
```
that is now kinda an anti pattern and we want to stop using it.
