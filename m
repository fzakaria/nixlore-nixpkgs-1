From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Fri, 13 Dec 2024 10:15:14 +0000
Message-ID: <345554.rc1883695397@nixpkgs.nixlore.dev>
In-Reply-To: <345554.rc1882917818@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.rc1882917818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1883695397
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    "-k 'not test_all_handlers[filesystem.extfs]'"
> +  ];
> +
> +  doInstallCheck = true;
> +
> +  nativeInstallCheckInputs = with python3.pkgs; [
> +    versionCheckHook
> +  ];

Looks like, `builtPythonPackage` overwrites this: https://github.com/NixOS/nixpkgs/blob/5b37bd1fd84170665ea72db71ae33acb4312572d/pkgs/development/interpreters/python/mk-python-derivation.nix#L383
