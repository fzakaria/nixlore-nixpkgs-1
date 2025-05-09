From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireplumber: add withSystemd option
Date: Fri, 09 May 2025 16:00:32 +0000
Message-ID: <405594.rc2081986153@nixpkgs.nixlore.dev>
In-Reply-To: <405594.patch.64e7cfb3232d@nixpkgs.nixlore.dev>
References: <405594@nixpkgs.nixlore.dev> <405594.patch.64e7cfb3232d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405594#discussion_r2081986153
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
> @@ -66,12 +67,15 @@ stdenv.mkDerivation rec {
> [...]
> +    [
> +      glib
> +    ]
> +    ++ lib.optional withSystemd systemd
> +    ++ [
> +      lua5_4
> +      pipewire
> +    ];

```suggestion
      lua5_4
      pipewire
    ]
    ++ lib.optional withSystemd systemd;
```

It feels odd to have a conditional smacked right on the middle of a list and an unconditional append right after...
