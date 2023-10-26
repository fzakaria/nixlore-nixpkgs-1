From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Thu, 26 Oct 2023 17:44:28 +0000
Message-ID: <263048.rc1373525508@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1372757912@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1372757912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1373525508
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6640,7 +6646,7 @@ self: super: with self; {
>    maya = callPackage ../development/python-modules/maya { };
>  
>    mayavi = pkgs.libsForQt5.callPackage ../development/python-modules/mayavi {
> -    inherit buildPythonPackage pythonOlder;
> +    inherit buildPythonPackage pythonOlder pythonAtLeast;

moving this down to the inherit with (self) should fix this right?
