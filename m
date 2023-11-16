From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python/hooks: restore catchConflictHook for python<3.10
Date: Thu, 16 Nov 2023 12:46:55 +0000
Message-ID: <267669.rc1395641436@nixpkgs.nixlore.dev>
In-Reply-To: <267669.patch.f292ef4958bf@nixpkgs.nixlore.dev>
References: <267669@nixpkgs.nixlore.dev> <267669.patch.f292ef4958bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267669#discussion_r1395641436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -107,8 +107,11 @@ in {
>      makePythonHook {
>        name = "python-catch-conflicts-hook";
>        substitutions = {
> -        inherit pythonInterpreter pythonSitePackages;
> -        catchConflicts=../catch_conflicts/catch_conflicts.py;
> +        inherit pythonInterpreter pythonSitePackages setuptools;

I think we can prevent many of the rebuilds by not inheriting setuptools here which also fixes  @vcunat concerns
