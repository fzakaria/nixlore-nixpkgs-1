From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toml-sort: init at 0.23.1
Date: Fri, 14 Jun 2024 11:40:53 +0000
Message-ID: <319793.rc1639697910@nixpkgs.nixlore.dev>
In-Reply-To: <319793.patch.6a8f3db202b8@nixpkgs.nixlore.dev>
References: <319793@nixpkgs.nixlore.dev> <319793.patch.6a8f3db202b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319793#discussion_r1639697910
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toml-sort/package.nix b/pkgs/by-name/to/toml-sort/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +let
> +  version = "0.23.1";
> +in
> +python3Packages.buildPythonPackage {

```suggestion
python3Packages.buildPythonApplication {
```
It seems `toml-sort` is mainly used as a cli, in this case we prefer `buildPythonApplication`
