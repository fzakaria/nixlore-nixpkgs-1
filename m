From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cot: mark as broken on Python 3.12 or superior
Date: Sun, 14 Jul 2024 12:34:11 +0000
Message-ID: <326930.rc1677126273@nixpkgs.nixlore.dev>
In-Reply-To: <326930.patch.7d7b2a54bcfc@nixpkgs.nixlore.dev>
References: <326930@nixpkgs.nixlore.dev> <326930.patch.7d7b2a54bcfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326930#discussion_r1677126273
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cot/default.nix b/pkgs/development/python-modules/cot/default.nix
> @@ -85,5 +85,6 @@ buildPythonPackage rec {
>      homepage = "https://github.com/glennmatthews/cot";
>      license = licenses.mit;
>      maintainers = with maintainers; [ evanjs ];
> +    broken = !pythonOlder "3.12"; # Does not build

Can you please add a more verbose explanation of _ why_ it doesn't build?
 Also I've seen the last commit is five years ago. No packages (from a quick `rg`) inside `nixpkgs` use this tool. Maybe we should just remove it
