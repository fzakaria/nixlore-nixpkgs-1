From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarkus: init at 3.8.3
Date: Sat, 23 Mar 2024 20:21:29 +0000
Message-ID: <298149.rc1536687526@nixpkgs.nixlore.dev>
In-Reply-To: <298149.rc1536685310@nixpkgs.nixlore.dev>
References: <298149@nixpkgs.nixlore.dev> <298149.rc1536685310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298149#discussion_r1536687526
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarkus/package.nix b/pkgs/by-name/qu/quarkus/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/quarkusio/quarkus/releases/download/${finalAttrs.version}/quarkus-cli-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-+HUVnd21q2xln58UR1QS0UFCjlY0sbf79ZkvWbRCH7Q=";
> +  };
> +
> +  launcher = writeScript "quarkus" ''
> +    #! ${bash}/bin/bash

I saw that makewrapper could do the trick without having to export vars. But as quarkus cli requires openjdk, is it a good idea to use it ?
EDIT: quarkus-cli in itself does not need jdk.
