From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python312Packages.python-etcd:_0.4.5_->_0.5.0-u?= =?utf-8?q?nstable-2023-10-31;_dr=E2=80=A6?=
Date: Sun, 28 Jul 2024 16:03:32 +0000
Message-ID: <330438.rc1694275153@nixpkgs.nixlore.dev>
In-Reply-To: <330438.rc1694220234@nixpkgs.nixlore.dev>
References: <330438@nixpkgs.nixlore.dev> <330438.rc1694220234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330438#discussion_r1694275153
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-etcd/default.nix b/pkgs/development/python-modules/python-etcd/default.nix
> @@ -34,8 +36,11 @@ buildPythonPackage rec {
> [...]
>  
> -  # Some issues with etcd not in path even though most tests passed
> -  doCheck = false;
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  preCheck = ''
> +    export PATH="${etcd_3_4}/bin:$PATH"
> +  '';

Cant replace with `etcd` for 2 reasons:

- `etcd` has a name collision with `python3Packages.etcd` so it wod require importing `pkgs` (`pkgs.etcd`)
- tests dont pass with `pkgs.etcd`, only with the `3.4` version
