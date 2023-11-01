From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste-classic: init at unstable-2020-12-08
Date: Wed, 01 Nov 2023 07:06:45 +0000
Message-ID: <264717.rc1378458821@nixpkgs.nixlore.dev>
In-Reply-To: <264717.patch.819198c11ff2@nixpkgs.nixlore.dev>
References: <264717@nixpkgs.nixlore.dev> <264717.patch.819198c11ff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264717#discussion_r1378458821
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/celeste-classic/package.nix b/pkgs/by-name/ce/celeste-classic/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-GANHqKB0N905QJOLaePKWkUuPl9UlL1iqvkMMvw/CC8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = with pkgs; [ SDL2 ];

```suggestion
  buildInputs = [ SDL2 ];
```

move SDL2 to derivation inputs and remove `with pkgs;`. In general, `pkgs` should only be taken as an input in *very* rare circumstances.
