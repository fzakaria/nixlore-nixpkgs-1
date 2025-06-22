From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules.nixosTest.setPackage: init
Date: Sun, 22 Jun 2025 20:45:02 +0000
Message-ID: <299542.rc2160485221@nixpkgs.nixlore.dev>
In-Reply-To: <299542.patch.ef1589dc8350@nixpkgs.nixlore.dev>
References: <299542@nixpkgs.nixlore.dev> <299542.patch.ef1589dc8350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299542#discussion_r2160485221
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostunnel/package.nix b/pkgs/by-name/gh/ghostunnel/package.nix
> @@ -35,18 +35,16 @@ buildGoModule (finalAttrs: {
> [...]
> +      services.ghostunnel.package = finalAttrs.finalPackage;
>      };
> +  in
> +  {
> +    nixos = nixosTests.ghostunnel.extendNixOS { inherit module; };
> +    /** does not support overriding yet! */
> +    podman = nixosTests.podman-tls-ghostunnel;
> +  };

Some back & forth between commits with formatting of `ghostunnel` here. Looking at the commit messages, I assume you don't want to squash this, so this should be cleaned up.
