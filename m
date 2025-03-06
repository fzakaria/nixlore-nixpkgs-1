From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lavalink: init at 4.0.8; nixos/lavalink: init
Date: Thu, 06 Mar 2025 07:34:15 +0000
Message-ID: <344687.rc1982833776@nixpkgs.nixlore.dev>
In-Reply-To: <344687.rc1982589015@nixpkgs.nixlore.dev>
References: <344687@nixpkgs.nixlore.dev> <344687.rc1982589015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344687#discussion_r1982833776
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24211,6 +24211,10 @@ with pkgs;
>  
>    rdkafka = callPackage ../development/libraries/rdkafka { };
>  
> +  lavalink = callPackage ../by-name/la/lavalink/package.nix {
> +    jdk = zulu17;
> +  };
> +

OpenJDK and Zulu are the recommended JDKs by the lavalink developers. We use a [generic `jdk` attribute for the override interface](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults) here. Changing this to `jdk = jdk21` or `jdk = jdk17` would probably be better
