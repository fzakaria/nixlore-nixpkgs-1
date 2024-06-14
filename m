From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mk-python-derivation: add pythonRelaxDepsHook
Date: Fri, 14 Jun 2024 11:48:11 +0000
Message-ID: <319573.rc1639705218@nixpkgs.nixlore.dev>
In-Reply-To: <319573.rc1639673543@nixpkgs.nixlore.dev>
References: <319573@nixpkgs.nixlore.dev> <319573.rc1639673543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319573#discussion_r1639705218
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -252,6 +252,7 @@ let
>        #    because the hook that checks for conflicts uses setuptools.
>        #
>        pythonCatchConflictsHook
> +    ] ++ optionals (attrs ? pythonRelaxDeps || attrs ? pythonRemoveDeps) [

Thanks for the review!
