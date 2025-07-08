From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.ruamel-yaml: some improvements
Date: Tue, 08 Jul 2025 12:24:31 +0000
Message-ID: <421313.rc2192371300@nixpkgs.nixlore.dev>
In-Reply-To: <421313.rc2190467525@nixpkgs.nixlore.dev>
References: <421313@nixpkgs.nixlore.dev> <421313.rc2190467525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421313#discussion_r2192371300
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ruamel-yaml/default.nix b/pkgs/development/python-modules/ruamel-yaml/default.nix
> @@ -19,13 +19,20 @@ buildPythonPackage rec {
> [...]
> +  patches = [
> +    # TODO: Upstream
> +    ./automagic-detect.patch
> +  ];
> +
> +  build-system = [ setuptools ];
> +  dependencies = [
> +    setuptools # pkg_resources

I'm not sure where it's used, but I got an error at runtime when I didn't have it there that was resolved by adding setuptools to the dependencies.
