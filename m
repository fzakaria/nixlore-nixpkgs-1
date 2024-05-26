From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.15.1 -> 0.17.0
Date: Sun, 26 May 2024 08:30:08 +0000
Message-ID: <314728.rc1615130728@nixpkgs.nixlore.dev>
In-Reply-To: <314728.rc1615127656@nixpkgs.nixlore.dev>
References: <314728@nixpkgs.nixlore.dev> <314728.rc1615127656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314728#discussion_r1615130728
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17129,6 +17129,8 @@ self: super: with self; {
>  
>    xnd = callPackage ../development/python-modules/xnd { };
>  
> +  xonsh = toPythonModule (pkgs.xonsh.override { });

Here should  be `xonsh = toPythonModule (pkgs.xonsh.override { python3Packages = self; });`? Not sure
