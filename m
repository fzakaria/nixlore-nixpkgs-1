From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf-plugins-core: init at 4.4.3
Date: Sun, 10 Dec 2023 20:38:17 +0000
Message-ID: <272997.rc1421812699@nixpkgs.nixlore.dev>
In-Reply-To: <272997.patch.d3ecf9002efc@nixpkgs.nixlore.dev>
References: <272997@nixpkgs.nixlore.dev> <272997.patch.d3ecf9002efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272997#discussion_r1421812699
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnf4/wrapper.nix b/pkgs/development/python-modules/dnf4/wrapper.nix
> @@ -0,0 +1,53 @@
> [...]
> +, plugins ? [ dnf-plugins-core ]
> +}:
> +let
> +  pluginPaths = map (p: "${p}/${python.sitePackages}/dnf-plugins") plugins;
> +in
> +
> +stdenv.mkDerivation {
> +  name = "dnf4-${dnf4-unwrapped.version}";

```suggestion
  pname = "dnf4";
  inherit (dnf4-unwrapped) version;
```
