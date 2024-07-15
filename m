From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-cli-extensions.containerapp: init at 0.3.53
Date: Mon, 15 Jul 2024 06:09:23 +0000
Message-ID: <326954.rc1677346840@nixpkgs.nixlore.dev>
In-Reply-To: <326954.patch.bdc99383543f@nixpkgs.nixlore.dev>
References: <326954@nixpkgs.nixlore.dev> <326954.patch.bdc99383543f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326954#discussion_r1677346840
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
> @@ -21,6 +21,14 @@
> [...]
>  
> +  containerapp = mkAzExtension rec {
> +    pname = "containerapp";
> +    version = "0.3.53";
> +    url = "https://azcliprod.blob.core.windows.net/cli-extensions/containerapp-${version}-py2.py3-none-any.whl";
> +    sha256 = "f9b4f3928469efcc1bfbc98cd906d9d92e72617e5c21cf3ade8b37651607c3e1";
> +    description = "Microsoft Azure Command-Line Tools Containerapp Extension";
> +  };

```suggestion
    description = "Microsoft Azure Command-Line Tools Containerapp Extension";
    propagatedBuildInputs = <TODO>
    meta.maintainers = with lib.maintainers; [ giggio ];
  };
```
Please add yourself as maintainer here.

Also, the required dependencies are still missing. Please re-check the output of the query-index script described in the README.
