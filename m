From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use cacert in Nextcloud
Date: Tue, 13 May 2025 10:05:12 +0000
Message-ID: <406252.rc2086433282@nixpkgs.nixlore.dev>
In-Reply-To: <406252.patch.d9b2922534b7@nixpkgs.nixlore.dev>
References: <406252@nixpkgs.nixlore.dev> <406252.patch.d9b2922534b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406252#discussion_r2086433282
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
> @@ -32,6 +33,10 @@ let
>          inherit packages;
>        };
>  
> +      patchPhase = ''

`postPatch`, please.

Overriding `patchPhase` means that `patches = []` is not applied anymore. We don't have any in here, but it's not too uncommon for people to do `nextcloud.overrideAttrs (_: { patches = [ custom-patches ]; })`.
