From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vzic: init at 0-unstable-2024-06-04
Date: Thu, 02 May 2024 10:22:23 +0000
Message-ID: <299093.rc1587397960@nixpkgs.nixlore.dev>
In-Reply-To: <299093.patch.b937d377424e@nixpkgs.nixlore.dev>
References: <299093@nixpkgs.nixlore.dev> <299093.patch.b937d377424e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299093#discussion_r1587397960
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vz/vzic/package.nix b/pkgs/by-name/vz/vzic/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    pkg-config
> +    tzdata
> +    glib
> +    libical
> +  ];
> +  OLSON_DIR = version;
> +  PRODUCT_ID = "-//NixOS//NONSGML Citadel calendar//EN";
> +  TZID_PREFIX = "/NixOS/Olson_%D_1/";

```suggestion
env = {
  OLSON_DIR = "tzdata" + version;
  PRODUCT_ID = "-//NixOS//NONSGML Citadel calendar//EN";
  TZID_PREFIX = "/NixOS/Olson_%D_1/";
};
```
