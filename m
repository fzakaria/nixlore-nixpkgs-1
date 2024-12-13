From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Fri, 13 Dec 2024 10:38:20 +0000
Message-ID: <345554.rc1883725775@nixpkgs.nixlore.dev>
In-Reply-To: <345554.rc1882917818@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.rc1882917818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1883725775
X-GitHub-Login: pluiedev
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

Yeah it should be in `nativeCheckInputs` for Python packages but `nativeInstallCheckInputs` anywhere else
