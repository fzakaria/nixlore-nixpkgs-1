From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.rx: update disable test reason
Date: Thu, 22 Aug 2024 19:04:55 +0000
Message-ID: <336219.rc1727671698@nixpkgs.nixlore.dev>
In-Reply-To: <336219.rc1727168860@nixpkgs.nixlore.dev>
References: <336219@nixpkgs.nixlore.dev> <336219.rc1727168860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336219#discussion_r1727671698
X-GitHub-Login: Sigmanificient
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

There is a notice about it above:
```
  # Use fetchPypi to avoid the updater script to migrate it to `reactivex` which
  # is being developed in the same repository

```
