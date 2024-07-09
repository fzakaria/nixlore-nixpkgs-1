From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash-bootstrap-components: change src location
Date: Tue, 09 Jul 2024 09:50:33 +0000
Message-ID: <325647.rc1670162213@nixpkgs.nixlore.dev>
In-Reply-To: <325647.patch.63cdc15d0b91@nixpkgs.nixlore.dev>
References: <325647@nixpkgs.nixlore.dev> <325647.patch.63cdc15d0b91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325647#discussion_r1670162213
X-GitHub-Login: Aleksanaa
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

```suggestion
  pythonImportsCheck = [
    "dash_bootstrap_components"
    "dash_bootstrap_components._components"
  ];
```

This catches the issue. Tested locally.
