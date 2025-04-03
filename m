From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages: prevent incorrect package definitions
Date: Thu, 03 Apr 2025 10:31:22 +0000
Message-ID: <394838.rc2026705744@nixpkgs.nixlore.dev>
In-Reply-To: <394838.rc2026614928@nixpkgs.nixlore.dev>
References: <394838@nixpkgs.nixlore.dev> <394838.rc2026614928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394838#discussion_r2026705744
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -33,6 +33,31 @@ in
>    ### Deprecated aliases - for backward compatibility
>  
>  mapAliases ({
> +  # Prevent incorrect Python packaging attempts.
> +  # Note: `{ python3, python3Packages, ... }: with python3Packages; [ ... python3 ]` still works, since `with` has lower priority.
> +  pythonPackages = throw "do not use pythonPackages when building Python packages, specify each used package as a separate argument"; # do not remove

Oh you are right. I forgot that I can use `python.pkgs` to access packages anyway. In that case I can switch to that.

Just to explain I am using overlay on the python package set with `pythonPackagesExtensions` and there `pythonPackages` is of course an intuitive way to access packages for the python version the package targets. Of course the same applies for `python` thus as you stated `python.pkgs` is the same as `pythonPackages`.
