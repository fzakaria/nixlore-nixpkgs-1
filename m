From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddsmt: init at 2.0.3
Date: Sun, 25 Feb 2024 13:12:50 +0000
Message-ID: <291341.rc1501818953@nixpkgs.nixlore.dev>
In-Reply-To: <291341.patch.42ac57986eb3@nixpkgs.nixlore.dev>
References: <291341@nixpkgs.nixlore.dev> <291341.patch.42ac57986eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291341#discussion_r1501818953
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dd/ddsmt/package.nix b/pkgs/by-name/dd/ddsmt/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "2.0.3";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "ddSMT";
> +    hash = "sha256-nmhEG4sUmgpgRUduVTtwDLGPJVKx+dEaPb+KjFRwV2Q=";
> +  };

I am not a fan of  `rec`:

```suggestion
let
  pname = "ddsmt";
  version = "2.0.3";
  src = fetchPypi {
    pname = "ddSMT";
    inherit version;
    hash = "sha256-nmhEG4sUmgpgRUduVTtwDLGPJVKx+dEaPb+KjFRwV2Q=";
  };
in 
python3Packages.buildPythonApplication rec {
  inherit pname version src;
  pyproject = true;
```
