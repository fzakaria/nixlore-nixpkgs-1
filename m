From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Sat, 03 Jan 2026 03:23:02 +0000
Message-ID: <391574.rc2658682314@nixpkgs.nixlore.dev>
In-Reply-To: <391574@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#discussion_r2658682314
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
> @@ -67,12 +76,19 @@ stdenv.mkDerivation {
>      ./sandbox.patch # Generate system units where they should be (nix store) instead of /etc/systemd/system
>    ];
>  
> +  ## peterhoeg suggested this change in #467831. Why do we need it? I don't know.
> +
> +  postPatch = ''
> +    substituteInPlace src/pty.c src/kmscon_conf.c docs/man/kmscon.1.xml.in \
> +    --replace-fail /bin/login ${lib.getExe' shadow "login"}

```suggestion
  postPatch = ''
    substituteInPlace src/pty.c src/kmscon_conf.c docs/man/kmscon.1.xml.in \
      --replace-fail /bin/login ${lib.getExe' shadow "login"}
```

/bin/login does not exist on a normal NixOS.
