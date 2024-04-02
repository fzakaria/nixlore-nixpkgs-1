From: "hennk" <hennk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetryPlugins.poeblix: renamed from poetryPlugins.poetry-plugin-poeblix
Date: Tue, 02 Apr 2024 12:29:13 +0000
Message-ID: <300432.rc1547785684@nixpkgs.nixlore.dev>
In-Reply-To: <300432.rc1545597148@nixpkgs.nixlore.dev>
References: <300432@nixpkgs.nixlore.dev> <300432.rc1545597148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300432#discussion_r1547785684
X-GitHub-Login: hennk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/plugins/poeblix.nix b/pkgs/tools/package-management/poetry/plugins/poeblix.nix
> @@ -16,20 +17,22 @@ buildPythonPackage rec {
> [...]
> -  doCheck = false;
> +  buildInputs = [
> +    poetry
> +  ];
> +
>    pythonImportsCheck = ["poeblix"];
>  
> +  # Needs a working poetry with this plugin already installed

@dotlambda I opened an upstream issue plus PR at https://github.com/spoorn/poeblix/issues/22 and reference it in the comment explaining why tests are disabled
