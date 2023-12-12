From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Tue, 12 Dec 2023 11:24:05 +0000
Message-ID: <263048.rc1423854637@nixpkgs.nixlore.dev>
In-Reply-To: <263048.patch.956abdcaeefa@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.patch.956abdcaeefa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1423854637
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6660,8 +6662,7 @@ self: super: with self; {
>    maya = callPackage ../development/python-modules/maya { };
>  
>    mayavi = pkgs.libsForQt5.callPackage ../development/python-modules/mayavi {
> -    inherit buildPythonPackage pythonOlder;
> -    inherit (self) pyface pygments numpy packaging vtk traitsui envisage apptools pyqt5;
> +    inherit (self) buildPythonPackage pythonOlder pythonAtLeast pyface pygments numpy packaging vtk traitsui envisage apptools pyqt5;

Also don't forget to revert the change for mayavi from here.
