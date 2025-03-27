From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.setuptools-scm: roll back tomli for < 3.11 support
Date: Thu, 27 Mar 2025 10:17:28 +0000
Message-ID: <393122.rc2016158930@nixpkgs.nixlore.dev>
In-Reply-To: <393122.rc2016002522@nixpkgs.nixlore.dev>
References: <393122@nixpkgs.nixlore.dev> <393122.rc2016002522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393122#discussion_r2016158930
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-scm/default.nix b/pkgs/development/python-modules/setuptools-scm/default.nix
> @@ -28,13 +42,13 @@ buildPythonPackage rec {
> [...]
> +  build-system = [ setuptools ] ++ lib.optionals (pythonOlder "3.11") [ tomli-patched ];
>  
>    dependencies = [
>      packaging
>      setuptools
>      typing-extensions
> -  ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
> +  ] ++ lib.optionals (pythonOlder "3.11") [ tomli-patched ];

oh sorry now i get it, you mean the runtime tomli isn't supposed to be pinned. gotcha.
