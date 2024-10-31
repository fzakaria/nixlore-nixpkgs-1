From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: python311Packages.nerfstudio: init at 1.1.2
Date: Thu, 31 Oct 2024 09:20:38 +0000
Message-ID: <320599.rc1824131585@nixpkgs.nixlore.dev>
In-Reply-To: <320599.patch.ead454f48452@nixpkgs.nixlore.dev>
References: <320599@nixpkgs.nixlore.dev> <320599.patch.ead454f48452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320599#discussion_r1824131585
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nerfacc/default.nix b/pkgs/development/python-modules/nerfacc/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  version = "0.5.3";
> +  pyproject = true;
> +  stdenv = if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv;
> +
> +  src = fetchFromGitHub {
> +    owner = "nerfstudio-project";
> +    repo = "nerfacc";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
