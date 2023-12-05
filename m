From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dnf4: init at 4.18.1
Date: Tue, 05 Dec 2023 00:42:20 +0000
Message-ID: <266635.rc1414703416@nixpkgs.nixlore.dev>
In-Reply-To: <266635.patch.0465f2806e56@nixpkgs.nixlore.dev>
References: <266635@nixpkgs.nixlore.dev> <266635.patch.0465f2806e56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266635#discussion_r1414703416
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6137,8 +6139,22 @@ self: super: with self; {
>  
>    libcloud = callPackage ../development/python-modules/libcloud { };
>  
> +  libcomps = lib.pipe pkgs.libcomps [
> +    toPythonModule
> +    (p: p.overrideAttrs (super: { meta = super.meta // { outputsToInstall = [ "py" ]; }; }))
> +    (p: p.override { inherit python; })
> +    (p: p.py)

the `.py` strikes me as yucky, but it is also incredibly creative and does reduce the install size. Note that the `propagatedBuildInputs` go to `dev` and not `py`. Luckily it seems these packages are unaffected
