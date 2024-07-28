From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openstackclient-full: init
Date: Sun, 28 Jul 2024 20:24:49 +0000
Message-ID: <330474.rc1694318556@nixpkgs.nixlore.dev>
In-Reply-To: <330474.patch.b5fc3a09e191@nixpkgs.nixlore.dev>
References: <330474@nixpkgs.nixlore.dev> <330474.patch.b5fc3a09e191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330474#discussion_r1694318556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23388,6 +23388,10 @@ with pkgs;
>    openslp = callPackage ../development/libraries/openslp { };
>  
>    openstackclient = with python311Packages; toPythonApplication python-openstackclient;
> +  openstackclient-full = openstackclient.overridePythonAttrs (attrs: {
> +    dependencies =
> +      attrs.dependencies ++ attrs.passthru.optional-dependencies.cli-plugins;
> +  });

```suggestion
  openstackclient-full = openstackclient.overridePythonAttrs (oldAttrs: {
    dependencies = oldAttrs.dependencies ++ oldAttrs.passthru.optional-dependencies.cli-plugins;
  });
```
