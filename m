From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] python310Packages.ipykernel: 6.25.2 -> 6.27.1
Date: Sun, 03 Dec 2023 06:25:34 +0000
Message-ID: <271693.rc1413010952@nixpkgs.nixlore.dev>
In-Reply-To: <271693.rc1412896828@nixpkgs.nixlore.dev>
References: <271693@nixpkgs.nixlore.dev> <271693.rc1412896828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271693#discussion_r1413010952
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipykernel/tests.nix b/pkgs/development/python-modules/ipykernel/tests.nix
> @@ -22,15 +23,26 @@ buildPythonPackage {
> [...]
>    ];
>  
>    preCheck = ''
>      export HOME=$(mktemp -d)
>    '';
>  
> -  disabledTests = lib.optionals stdenv.isDarwin ([
> +  disabledTests = [ # The follwing three tests fail for unclear reasons.

"Ignoring" this here since this is just a backport PR of what was already merged in master - let's not make the release branch and master diverge unless we really need to.
