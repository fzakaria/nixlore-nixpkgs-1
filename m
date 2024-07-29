From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pavucontrol: 5.0 -> 6.0 and a refactor
Date: Mon, 29 Jul 2024 15:06:20 +0000
Message-ID: <330873.rc1695402676@nixpkgs.nixlore.dev>
In-Reply-To: <330873.patch.f7856360504d@nixpkgs.nixlore.dev>
References: <330873@nixpkgs.nixlore.dev> <330873.patch.f7856360504d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330873#discussion_r1695402676
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pavucontrol/default.nix b/pkgs/applications/audio/pavucontrol/default.nix
> @@ -1,56 +1,72 @@
> [...]
> +    meson
> +    ninja
> +  ];
>  
> -  configureFlags = [ "--disable-lynx" ];
> +  mesonFlags = [
> +    "--prefix=${placeholder "out"}"
> +    "-Dlynx=false"

```suggestion
    (lib.mesonBool "lynx" false)
```

https://noogle.dev/f/lib/mesonBool
