From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dnf4: init at 4.18.1
Date: Tue, 05 Dec 2023 16:43:07 +0000
Message-ID: <266635.rc1415958320@nixpkgs.nixlore.dev>
In-Reply-To: <266635.rc1414703416@nixpkgs.nixlore.dev>
References: <266635@nixpkgs.nixlore.dev> <266635.rc1414703416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266635#discussion_r1415958320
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

it's fine really. i just hadn't seen it before
