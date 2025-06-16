From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pyside6-fluent-widgets: init at 1.8.1
Date: Mon, 16 Jun 2025 17:38:20 +0000
Message-ID: <415446.rc2150520372@nixpkgs.nixlore.dev>
In-Reply-To: <415446.patch.ffb1eb55aeda@nixpkgs.nixlore.dev>
References: <415446@nixpkgs.nixlore.dev> <415446.patch.ffb1eb55aeda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415446#discussion_r2150520372
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6-fluent-widgets/default.nix b/pkgs/development/python-modules/pyside6-fluent-widgets/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  dependencies = [
> +    pyside6
> +    pysidesix-frameless-window
> +    darkdetect
> +  ];
> +
> +  pythonImportsCheck = [ "qfluentwidgets" ];
> +

Either:
```nix
# no tests
doCheck = false;
```
or
```nix
nativeCheckInputs = [
  pytestCheckHook
];
```
