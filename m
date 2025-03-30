From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyotb: init at 2.1.0
Date: Sun, 30 Mar 2025 13:05:15 +0000
Message-ID: <394552.rc2020152031@nixpkgs.nixlore.dev>
In-Reply-To: <394552.rc2020138943@nixpkgs.nixlore.dev>
References: <394552@nixpkgs.nixlore.dev> <394552.rc2020138943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394552#discussion_r2020152031
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12772,6 +12772,8 @@ self: super: with self; {
>  
>    pyosohotwaterapi = callPackage ../development/python-modules/pyosohotwaterapi { };
>  
> +  pyotb = callPackage ../development/python-modules/pyotb { inherit python; };

> No, if you take python as input, it will be substituted with the "current" python.

Sorry, you mean `python` or `python3` here ?

> I.e., when building python312Packages.pyotb it will be python 3.12, and when building python313Packages.pyotb, it will be python 3.13.

Then isn't this what we want ? Because ideally we want `otb's python bindings` to be complied with that specific version of python (python312 or python313) and then we build `pyotb` for that version. 

Example:
- python312Packages.pyotb, then otb's python = python312
- python312Packages.pyotb, then otb's  python = python313
