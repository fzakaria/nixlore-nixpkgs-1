From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bcachefs unlock generator
Date: Sat, 08 Feb 2025 03:22:33 +0000
Message-ID: <345207.rc1947422826@nixpkgs.nixlore.dev>
In-Reply-To: <345207.patch.4dac46c67d4e@nixpkgs.nixlore.dev>
References: <345207@nixpkgs.nixlore.dev> <345207.patch.4dac46c67d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345207#discussion_r1947422826
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcachefs-fstab-generator/package.nix b/pkgs/by-name/bc/bcachefs-fstab-generator/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ElvishJerricco";
> +    repo = "bcachefs-fstab-generator";
> +    rev = "c98b7dd19a1ffda0e3137e417822e3d79e208f5f";
> +    hash = "sha256-WeZZ96fq9aQ+OMfpj5yqk2X+qthLJGgITg9cV7VOD7o=";
> +  };
> +
> +  cargoHash = "sha256-yiB0iPMQ/gUEUi9/QSIiAVfcwYtXW5PEKPv/vapr4qM=";

The recent Rust upgrade I believe broke this hash. Probably want to switch this to `useFetchCargoVendor`:

```suggestion
  useFetchCargoVendor = true;
  cargoHash = "sha256-W9p8EEluU0+BSz3zR1LuQ6IgVYaZtuaIfpM4BDRH0WM=";
```
