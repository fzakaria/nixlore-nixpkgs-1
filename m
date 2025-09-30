From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onionbalance: init at 0.2.4
Date: Tue, 30 Sep 2025 18:30:55 +0000
Message-ID: <418363.rc2392484789@nixpkgs.nixlore.dev>
In-Reply-To: <418363.patch.4e11ddec246d@nixpkgs.nixlore.dev>
References: <418363@nixpkgs.nixlore.dev> <418363.patch.4e11ddec246d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418363#discussion_r2392484789
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onionbalance/package.nix b/pkgs/by-name/on/onionbalance/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  lib,
> +  python313Packages,
> +  fetchFromGitLab,
> +}:
> +
> +python313Packages.buildPythonPackage rec {
> +  pname = "onionbalance";
> +  version = "0.2.4";

```suggestion
  version = "0.2.4";

  pyproject = true;
```
This is recommended for new Python packages. Also, consider using `buildPythonApplication`, since this is just a binary.
