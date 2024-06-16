From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli-extensions.rdbms-connect: init at 1.0.6
Date: Sun, 16 Jun 2024 13:20:27 +0000
Message-ID: <317841.rc1641859005@nixpkgs.nixlore.dev>
In-Reply-To: <317841.patch.4e798ba01d04@nixpkgs.nixlore.dev>
References: <317841@nixpkgs.nixlore.dev> <317841.patch.4e798ba01d04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317841#discussion_r1641859005
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/extensions-manual.nix b/pkgs/tools/admin/azure-cli/extensions-manual.nix
> @@ -9,8 +11,21 @@
>      url = "https://github.com/Azure/azure-devops-cli-extension/releases/download/20240206.1/azure_devops-${version}-py2.py3-none-any.whl";
>      sha256 = "658a2854d8c80f874f9382d421fa45abf6a38d00334737dda006f8dec64cf70a";
>      description = "Tools for managing Azure DevOps";
> +    propagatedBuildInputs = with python3Packages; [ distro ];
> +  };
> +
> +  rdbms-connect = mkAzExtension rec {
> +    pname = "rdbms-connect";

As these extensions can't be manually updated, could you add yourself as maintainer?
