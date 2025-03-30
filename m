From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyotb: init at 2.1.0
Date: Sun, 30 Mar 2025 13:09:54 +0000
Message-ID: <394552.rc2020153011@nixpkgs.nixlore.dev>
In-Reply-To: <394552.rc2020138943@nixpkgs.nixlore.dev>
References: <394552@nixpkgs.nixlore.dev> <394552.rc2020138943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394552#discussion_r2020153011
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12772,6 +12772,8 @@ self: super: with self; {
>  
>    pyosohotwaterapi = callPackage ../development/python-modules/pyosohotwaterapi { };
>  
> +  pyotb = callPackage ../development/python-modules/pyotb { inherit python; };

> Sorry, you mean `python` or `python3` here ?

I tested with `python`.



> Then isn't this what we want ? Because ideally we want `otb` to be complied with that specific version of python (python312 or python313) and then we build pyotb for that version.

This is what my proposition does, no?
Building `python312Packages.pyotb` will build `otb` with `python` which will be `python312` in this case.
Building `python313Packages.pyotb` will build `otb` with `python` which will be `python313`.
