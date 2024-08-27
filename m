From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.rx: update disable test reason
Date: Tue, 27 Aug 2024 12:30:07 +0000
Message-ID: <336219.rc1732758240@nixpkgs.nixlore.dev>
In-Reply-To: <336219.rc1727168860@nixpkgs.nixlore.dev>
References: <336219@nixpkgs.nixlore.dev> <336219.rc1727168860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336219#discussion_r1732758240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rx/default.nix b/pkgs/development/python-modules/rx/default.nix
> @@ -20,12 +23,7 @@ buildPythonPackage rec {
> [...]
>  
> -  nativeCheckInputs = [ nose ];
> -
> -  # Some tests are nondeterministic. (`grep sleep -r tests`)
> -  # test_timeout_schedule_action_cancel: https://hydra.nixos.org/build/74954646
> -  # test_new_thread_scheduler_timeout: https://hydra.nixos.org/build/74949851
> -  doCheck = false;
> +  doCheck = false; # PyPI tarball does not provides tests

That's not a valid reason. We can just disable the update bot.
