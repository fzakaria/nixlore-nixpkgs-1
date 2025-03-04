From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Tue, 04 Mar 2025 02:05:38 +0000
Message-ID: <386013.rc1978492449@nixpkgs.nixlore.dev>
In-Reply-To: <386013.rc1978362496@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev> <386013.rc1978362496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#discussion_r1978492449
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/symbolic/default.nix b/pkgs/development/python-modules/symbolic/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    hash = "sha256-3u4MTzaMwryGpFowrAM/MJOmnU8M+Q1/0UtALJib+9A=";
> +    # for some reason the `py` directory in the tarball is empty, so we fetch the source via git instead
> +    forceFetchGit = true;
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit pname version src;
> +    inherit postPatch;

`nixfmt` would change this to
```nix
    inherit
      pname
      version
      src
      postPatch
      ;
```
