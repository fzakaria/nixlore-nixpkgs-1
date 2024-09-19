From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mamba-ssm: init at 2.2.2
Date: Thu, 19 Sep 2024 19:18:27 +0000
Message-ID: <341195.rc1767484851@nixpkgs.nixlore.dev>
In-Reply-To: <341195.rc1759624818@nixpkgs.nixlore.dev>
References: <341195@nixpkgs.nixlore.dev> <341195.rc1759624818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341195#discussion_r1767484851
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/causal-conv1d/default.nix b/pkgs/development/python-modules/causal-conv1d/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    owner = "Dao-AILab";
> +    repo = "causal-conv1d";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-p5x5u3zEmEMN3mWd88o3jmcpKUnovTvn7I9jIOj/ie0=";
> +  };
> +
> +  build-system = [
> +    ninja

Ah, OK. I checked, it's just a "normal" cpp_extension and ofc it's doing `import torch` in `setup.py` which screws up all of the cross stuff.

Can't judge about semantics yet, but the way we implement `build-system` (mapping it into `nativeBuildInputs`) this is obviously not the `torch` we want to link against, because we want to link `torch` from `buildInputs`
