From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 11 Mar 2025 22:09:53 +0000
Message-ID: <388463.rc1990190842@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc1990188442@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc1990188442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r1990190842
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11306,6 +11306,8 @@ with pkgs;
>  
>    dodgy = with python3Packages; toPythonApplication dodgy;
>  
> +  dovecot_2_3 = callPackage ../by-name/do/dovecot/2_3.nix { };

do we want `legacyPackages.<arch>.dovecot` (without version) to default to `2_4` *and* have a separate 2_4 package? cuz `do/dovecot/package.nix` just has `import ./2_4.nix` in it, which makes `dovecot` default to 2_4

I was thinking just default to 2_4 and have a separate 2_3 that we'll set as the default for people on stateVersion 25.05 and below (assuming I get this done in time :p )...
