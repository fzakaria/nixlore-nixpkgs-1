From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: fix installing extensions externally
Date: Tue, 07 May 2024 05:54:29 +0000
Message-ID: <309672.rc1591849214@nixpkgs.nixlore.dev>
In-Reply-To: <309672.patch.1c44ccf3a7e3@nixpkgs.nixlore.dev>
References: <309672@nixpkgs.nixlore.dev> <309672.patch.1c44ccf3a7e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309672#discussion_r1591849214
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/default.nix b/pkgs/tools/admin/azure-cli/default.nix
> @@ -207,6 +207,7 @@ py.pkgs.toPythonApplication (py.pkgs.buildAzureCliPackage rec {
>      packaging
>      paramiko
>      pbr
> +    pip

Can we add pip conditionally in case `withImmutableConfig` is false?
