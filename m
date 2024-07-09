From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash-bootstrap-components: change src location
Date: Tue, 09 Jul 2024 13:42:16 +0000
Message-ID: <325647.rc1670556275@nixpkgs.nixlore.dev>
In-Reply-To: <325647.rc1670162213@nixpkgs.nixlore.dev>
References: <325647@nixpkgs.nixlore.dev> <325647.rc1670162213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325647#discussion_r1670556275
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash-bootstrap-components/default.nix b/pkgs/development/python-modules/dash-bootstrap-components/default.nix
> @@ -28,8 +27,7 @@ buildPythonPackage rec {
>    # Tests a additional requirements
>    doCheck = false;
>  
> -  # Circular import
> -  # pythonImportsCheck = [ "dash_bootstrap_components" ];
> +  pythonImportsCheck = [ "dash_bootstrap_components" ];

thanks for reviewing! I don't think adding the extra import check is necessary, the `dash_bootstrap_components` import on its own was failing without this change, but had been commented out for some reason.
