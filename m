From: "berquist" <berquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.numpy-groupies: remove broken updateScript
Date: Fri, 16 Aug 2024 01:46:24 +0000
Message-ID: <334084.rc1719190873@nixpkgs.nixlore.dev>
In-Reply-To: <334084.patch.84fc8e02b4ca@nixpkgs.nixlore.dev>
References: <334084@nixpkgs.nixlore.dev> <334084.patch.84fc8e02b4ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334084#discussion_r1719190873
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy-groupies/default.nix b/pkgs/development/python-modules/numpy-groupies/default.nix
> @@ -38,8 +37,6 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "numpy_groupies" ];
>  
> -  passthru.updateScript = gitUpdater { tagPrefix = "v"; };

Sorry, this should have been `unstableGitUpdater`.  Though then it should say this is not necessary (this is from Git, not PyPI) somewhere in https://github.com/NixOS/nixpkgs/blob/0da03f4801250961bc42d177711efaa4b79cec3e/doc/languages-frameworks/python.section.md so that one doesn't read https://github.com/NixOS/nixpkgs/blob/0da03f4801250961bc42d177711efaa4b79cec3e/pkgs/README.md#automatic-package-updates and then think it should be added to all packages.
