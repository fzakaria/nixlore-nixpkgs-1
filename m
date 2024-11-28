From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Thu, 28 Nov 2024 03:14:30 +0000
Message-ID: <359718.rc1861456187@nixpkgs.nixlore.dev>
In-Reply-To: <359718.patch.bfc2dd5fecbc@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev> <359718.patch.bfc2dd5fecbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#discussion_r1861456187
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12273,6 +12289,8 @@ self: super: with self; {
>  
>    pyric = callPackage ../development/python-modules/pyric { };
>  
> +  pyright = callPackage ../development/python-modules/pyright { };

Adding pyright to python packages seems to be causing many packages to rebuild.
It looks like crewai-tools only depends on it for development and is not imported anywhere. I think you could remove pyright and remove the dependency from crewai-tools using something like this:

```nix
pythonRemoveDeps = [
  "pyright"
];
```

Additional resource: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonrelaxdepshook-using-pythonrelaxdepshook
