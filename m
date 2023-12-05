From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dnf4: init at 4.18.1
Date: Tue, 05 Dec 2023 10:50:59 +0000
Message-ID: <266635.rc1415350522@nixpkgs.nixlore.dev>
In-Reply-To: <266635.rc1414703416@nixpkgs.nixlore.dev>
References: <266635@nixpkgs.nixlore.dev> <266635.rc1414703416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266635#discussion_r1415350522
X-GitHub-Login: katexochen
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

I've just copied that from somewhere else in that file :sweat_smile: 
I'm not sure how I can improve this, do you have a concrete suggestion?
