From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.guestfs: disable
Date: Thu, 27 Feb 2025 17:24:43 +0000
Message-ID: <385536.rc1974040601@nixpkgs.nixlore.dev>
In-Reply-To: <385536.patch.08ca524e46da@nixpkgs.nixlore.dev>
References: <385536@nixpkgs.nixlore.dev> <385536.patch.08ca524e46da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385536#discussion_r1974040601
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/guestfs/default.nix b/pkgs/development/python-modules/guestfs/default.nix
> @@ -30,6 +31,8 @@ buildPythonPackage rec {
>      description = "Use libguestfs from Python";
>      license = licenses.lgpl2Plus;
>      maintainers = with maintainers; [ grahamc ];
> +    # undefined symbol: PyEval_CallObject
> +    broken = pythonAtLeast "3.13";

Use `disabled` instead.
