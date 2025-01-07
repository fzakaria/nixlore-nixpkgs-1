From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: Build as a standalone without Python
Date: Tue, 07 Jan 2025 17:06:29 +0000
Message-ID: <358029.rc1905795464@nixpkgs.nixlore.dev>
In-Reply-To: <358029.patch.d2d7c7e3e36e@nixpkgs.nixlore.dev>
References: <358029@nixpkgs.nixlore.dev> <358029.patch.d2d7c7e3e36e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358029#discussion_r1905795464
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14282,9 +14282,7 @@ self: super: with self; {
>  
>    rubymarshal = callPackage ../development/python-modules/rubymarshal { };
>  
> -  ruff = toPythonModule (pkgs.ruff.override {
> -    python3Packages = self;
> -  });
> +  ruff = callPackage ../development/python-modules/ruff { };

```suggestion
  ruff = callPackage ../development/python-modules/ruff {
    inherit (pkgs) ruff;
  };
```
