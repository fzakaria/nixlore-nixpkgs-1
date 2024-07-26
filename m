From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.{ax,botorch}: relax version requirements
Date: Fri, 26 Jul 2024 15:13:58 +0000
Message-ID: <328732.rc1693240631@nixpkgs.nixlore.dev>
In-Reply-To: <328732.patch.61d0d004f843@nixpkgs.nixlore.dev>
References: <328732@nixpkgs.nixlore.dev> <328732.patch.61d0d004f843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328732#discussion_r1693240631
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/botorch/default.nix b/pkgs/development/python-modules/botorch/default.nix
> @@ -26,6 +26,11 @@ buildPythonPackage rec {
>      hash = "sha256-YX/G46U09y/VZuWZhKY8zU0Y+bf0NKumzSGYUWvrq/0=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace requirements.txt \
> +      --replace-warn 'gpytorch==' 'gpytorch>='

Does `relaxPythonDeps` not handle this?
