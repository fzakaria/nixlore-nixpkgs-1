From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: remove top level with
Date: Mon, 09 Sep 2024 04:06:26 +0000
Message-ID: <340641.rc1749529119@nixpkgs.nixlore.dev>
In-Reply-To: <340641.patch.9210e699c0c1@nixpkgs.nixlore.dev>
References: <340641@nixpkgs.nixlore.dev> <340641.patch.9210e699c0c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340641#discussion_r1749529119
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
> @@ -57,7 +61,7 @@ with self; with super; {
>  
>    pyparsing = callPackage ../development/python2-modules/pyparsing { };
>  
> -  pytest = pytest_4;
> +  pytest = super.pytest_4;

```suggestion
  pytest = self.pytest_4;
```

`pytest_4` wouldn't be defined prior to this overlay
