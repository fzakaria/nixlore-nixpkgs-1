From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312package.metaflow: init at 2.13.9
Date: Tue, 11 Feb 2025 06:37:00 +0000
Message-ID: <380873.rc1950305456@nixpkgs.nixlore.dev>
In-Reply-To: <380873.rc1950293900@nixpkgs.nixlore.dev>
References: <380873@nixpkgs.nixlore.dev> <380873.rc1950293900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380873#discussion_r1950305456
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metaflow/default.nix b/pkgs/development/python-modules/metaflow/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pythonImportsCheck = [ "metaflow" ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    numpy
> +  ];
> +
> +  # missing metaflow_test

You probably wanna `cd test/core` in `preCheck`: https://github.com/Netflix/metaflow/blob/32bfbdff5880720b9bbba5a9e8df8d413f31505e/test_runner#L19
