From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xen: init at 4.19.0
Date: Sat, 28 Sep 2024 20:06:27 +0000
Message-ID: <345171.rc1779747372@nixpkgs.nixlore.dev>
In-Reply-To: <345171.rc1779744606@nixpkgs.nixlore.dev>
References: <345171@nixpkgs.nixlore.dev> <345171.rc1779744606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345171#discussion_r1779747372
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17550,6 +17550,10 @@ self: super: with self; {
>      inherit (pkgs) graphviz;
>    };
>  
> +  xen = toPythonModule (pkgs.xen-slim.override {

I'm still not exactly sure why we're shipping 24.11 with a clearly broken Meson. Have you tried using 3.12 but overriding the python package to include `setuptools`? I tried it myself a few weeks ago but didn't have any success, but it's probably because I'm not very familiar with the python ecosystem.
