From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python312Packages.python-etcd:_0.4.5_->_0.5.0-u?= =?utf-8?q?nstable-2023-10-31;_dr=E2=80=A6?=
Date: Tue, 30 Jul 2024 13:06:15 +0000
Message-ID: <330438.rc1696931819@nixpkgs.nixlore.dev>
In-Reply-To: <330438.patch.e061d3e939d4@nixpkgs.nixlore.dev>
References: <330438@nixpkgs.nixlore.dev> <330438.patch.e061d3e939d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330438#discussion_r1696931819
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-etcd/default.nix b/pkgs/development/python-modules/python-etcd/default.nix
> @@ -1,41 +1,48 @@
> [...]
> +    pytestCheckHook
> +    etcd_3_4
> +    mock
> +    pyopenssl
> +  ];
>  
> -  # Some issues with etcd not in path even though most tests passed
> -  doCheck = false;

enabling tests broke aarch64 and this was merged before ofborg had a chance to make this visible. please consider being a bit more patient to avoid breakage.

here's one solution, or we could try upgrading the etcd dependency. https://github.com/NixOS/nixpkgs/pull/331082
