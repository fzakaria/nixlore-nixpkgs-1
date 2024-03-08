From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hurry-filesize: init at 0.9
Date: Fri, 08 Mar 2024 01:22:04 +0000
Message-ID: <294132.rc1517049192@nixpkgs.nixlore.dev>
In-Reply-To: <294132.patch.e5693c35e1f7@nixpkgs.nixlore.dev>
References: <294132@nixpkgs.nixlore.dev> <294132.patch.e5693c35e1f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294132#discussion_r1517049192
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hurry-filesize/default.nix b/pkgs/development/python-modules/hurry-filesize/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +
> +  # project has no repo...
> +  # fix implicit namespaces (PEP 420) warning
> +  patches = [ ./use-pep-420-implicit-namespace-package.patch ];
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
Recently, we have changed to use `build-system` instead of `nativeBuildInputs`.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
