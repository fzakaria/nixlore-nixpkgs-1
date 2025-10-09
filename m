From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dput-ng: Add missing dependency python3Packages.distro-info, install required configuration files
Date: Thu, 09 Oct 2025 22:22:36 +0000
Message-ID: <417346.rc2418081736@nixpkgs.nixlore.dev>
In-Reply-To: <417346.patch.96eca034d0b7@nixpkgs.nixlore.dev>
References: <417346@nixpkgs.nixlore.dev> <417346.patch.96eca034d0b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417346#discussion_r2418081736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/distro-info/default.nix b/pkgs/development/python-modules/distro-info/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      --replace-fail /usr/share/distro-info ${distro-info-data}/share/distro-info
> +  '';
> +
> +  build-system = [ setuptools ];
> +  pypaBuildFlags = "python";
> +  nativeCheckInputs = [
> +    flake8
> +    pylint

```suggestion
```
Please omit linters so that we do not cause build failures when updating them
