From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli-extensions.rdbms-connect: init at 1.0.6
Date: Sun, 16 Jun 2024 13:44:30 +0000
Message-ID: <317841.rc1641867094@nixpkgs.nixlore.dev>
In-Reply-To: <317841.patch.249b0c23b8e5@nixpkgs.nixlore.dev>
References: <317841@nixpkgs.nixlore.dev> <317841.patch.249b0c23b8e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317841#discussion_r1641867094
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/default.nix b/pkgs/tools/admin/azure-cli/default.nix
> @@ -233,7 +233,7 @@ py.pkgs.toPythonApplication (py.pkgs.buildAzureCliPackage rec {
>      # pip is required to install extensions locally, but it's not needed if
>      # we're using the default immutable configuration.
>      pip
> -  ];
> +  ] ++ lib.concatMap (extension: extension.propagatedBuildInputs) withExtensions;

I'm always confused this isn't happening automatically. Thanks for the fix!
