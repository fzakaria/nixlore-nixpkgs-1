From: "Lilacious" <Lilacious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] explo: init at 1.0.1
Date: Sun, 12 Oct 2025 16:52:12 +0000
Message-ID: <421299.rc2424577453@nixpkgs.nixlore.dev>
In-Reply-To: <421299.rc2191396424@nixpkgs.nixlore.dev>
References: <421299@nixpkgs.nixlore.dev> <421299.rc2191396424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421299#discussion_r2424577453
X-GitHub-Login: Lilacious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/explo/package.nix b/pkgs/by-name/ex/explo/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    "-w"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/main $out/bin/explo
> +  '';
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];

Hi, can this be resolved without `doInstallCheck`? Because Explo doesn't print its current version number in anyway so it cannot pass the check unfortunately.
