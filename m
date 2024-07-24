From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rockcraft: init at 1.2.2
Date: Wed, 24 Jul 2024 13:54:58 +0000
Message-ID: <295646.rc1689863232@nixpkgs.nixlore.dev>
In-Reply-To: <295646.patch.9e2f09922ed4@nixpkgs.nixlore.dev>
References: <295646@nixpkgs.nixlore.dev> <295646.patch.9e2f09922ed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295646#discussion_r1689863232
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10529,6 +10541,8 @@ self: super: with self; {
>  
>    pydantic-settings = callPackage ../development/python-modules/pydantic-settings { };
>  
> +  pydantic-yaml-0 = callPackage ../development/python-modules/pydantic-yaml-0 { };

We only allow multiple versions in `python-packages.nix` in very rare cases. Why was this done?
Anyway, it should have been
```suggestion
  pydantic-yaml_0 = callPackage ../development/python-modules/pydantic-yaml/0.nix { };
```
