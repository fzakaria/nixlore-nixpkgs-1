From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Tue, 09 Apr 2024 18:20:45 +0000
Message-ID: <301350.rc1558112909@nixpkgs.nixlore.dev>
In-Reply-To: <301350.patch.b0b3172fb409@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev> <301350.patch.b0b3172fb409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#discussion_r1558112909
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1375,6 +1375,8 @@ with pkgs;
>  
>    substituteAllFiles = callPackage ../build-support/substitute-files/substitute-all-files.nix { };
>  
> +  substituteAttrs = callPackage ../build-support/substitute/substitute-attrs.nix { };

Do you think in this case it'd be good to make a start with [ending a homonym](https://github.com/NixOS/nixpkgs/issues/237216#issuecomment-2045821891)?

Something like:

```suggestion
  replaceByAttrs = callPackage ../build-support/substitute/substitute-attrs.nix { };
```
