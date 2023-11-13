From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dnf4: init at 4.18.1
Date: Mon, 13 Nov 2023 16:09:52 +0000
Message-ID: <266635.rc1391330923@nixpkgs.nixlore.dev>
In-Reply-To: <266635.rc1390965344@nixpkgs.nixlore.dev>
References: <266635@nixpkgs.nixlore.dev> <266635.rc1390965344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266635#discussion_r1391330923
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6137,8 +6137,22 @@ self: super: with self; {
> [...]
>    libcst = callPackage ../development/python-modules/libcst { };
>  
> +  libdnf = lib.pipe pkgs.libdnf [
> +    toPythonModule
> +    (p: p.overrideAttrs (super: { meta = super.meta // { outputsToInstall = [ "py" ]; }; }))
> +    (p: p.override { inherit python; })
> +    (p: p.py)
> +  ];

Thanks for catching this, there was a patch missing in libdnf to fix the install path.
