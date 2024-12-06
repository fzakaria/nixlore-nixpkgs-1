From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codecov-cli: init at 9.1.1
Date: Fri, 06 Dec 2024 06:04:52 +0000
Message-ID: <358490.rc1872651658@nixpkgs.nixlore.dev>
In-Reply-To: <358490.patch.d377d2b0a509@nixpkgs.nixlore.dev>
References: <358490@nixpkgs.nixlore.dev> <358490.patch.d377d2b0a509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358490#discussion_r1872651658
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codecov-cli/package.nix b/pkgs/by-name/co/codecov-cli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  fetchPypi,
> +  python3Packages,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "codecov-cli";
> +  version = "9.0.4";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
and set `build-system = [ setuptools ]` to avoid the legacy build.
