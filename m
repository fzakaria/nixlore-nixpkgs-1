From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] angr-management: init at 9.2.130
Date: Mon, 09 Dec 2024 12:27:32 +0000
Message-ID: <360310.rc1875898285@nixpkgs.nixlore.dev>
In-Reply-To: <360310@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310#discussion_r1875898285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
> @@ -48,20 +53,12 @@ buildPythonPackage rec {
> [...]
> -
> -  pythonRelaxDeps = [
> -    "capstone"
> -    "unicorn"
> +  build-system = with overriddenPython.pkgs; [
> +    setuptools
> +    overriddenPython.pkgs.unicorn # must explicitly reference
>    ];

This feels very hacked together
