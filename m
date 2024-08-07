From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Wed, 07 Aug 2024 04:45:30 +0000
Message-ID: <323927.rc1706373360@nixpkgs.nixlore.dev>
In-Reply-To: <323927.rc1704881120@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev> <323927.rc1704881120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1706373360
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aider/package.nix b/pkgs/by-name/ai/aider/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    owner = "paul-gauthier";
> +    repo = "aider";
> +    rev = "v${version}";
> +    hash = "sha256-kDGmP6X59H0nGPChSTiOBTbnJS3NRQqywjpo9qoB/rg=";
> +  };
> +
> +  build-system = with python3.pkgs; [
> +    pythonRelaxDepsHook

https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-parameters describes them as:
```
nativeBuildInputs ? []: Build-time only dependencies. Typically executables.

build-system ? []: Build-time only Python dependencies. Items listed in build-system.requires/setup_requires.
```
so `nativeBuildInputs` is more reasonable, just like the other hook
