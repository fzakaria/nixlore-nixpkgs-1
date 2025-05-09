From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove python = python3
Date: Fri, 09 May 2025 16:22:06 +0000
Message-ID: <405470.rc2082025510@nixpkgs.nixlore.dev>
In-Reply-To: <405470.patch.03432cd21822@nixpkgs.nixlore.dev>
References: <405470@nixpkgs.nixlore.dev> <405470.patch.03432cd21822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405470#discussion_r2082025510
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10309,7 +10310,7 @@ self: super: with self; {
>    openapi3 = callPackage ../development/python-modules/openapi3 { };
>  
>    openbabel-bindings = callPackage ../development/python-modules/openbabel-bindings {
> -    openbabel = callPackage ../development/libraries/openbabel { inherit (self) python; };
> +    openbabel = pkgs.openbabel.override { python3 = self.python; };

```suggestion
    openbabel = pkgs.openbabel.override { python3 = python; };
```

The `self` here should be redundant.
