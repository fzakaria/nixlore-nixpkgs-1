From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python312Packages.python-etcd:_0.4.5_->_0.5.0-u?= =?utf-8?q?nstable-2023-10-31;_dr=E2=80=A6?=
Date: Sun, 28 Jul 2024 16:52:06 +0000
Message-ID: <330438.rc1694282236@nixpkgs.nixlore.dev>
In-Reply-To: <330438.patch.e061d3e939d4@nixpkgs.nixlore.dev>
References: <330438@nixpkgs.nixlore.dev> <330438.patch.e061d3e939d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330438#discussion_r1694282236
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-etcd/default.nix b/pkgs/development/python-modules/python-etcd/default.nix
> @@ -1,41 +1,45 @@
> [...]
>  
> -  buildInputs = [
> -    nose
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
>      mock
>      pyopenssl

These are only required for testing, so they should go in `nativeCheckInputs`.
