From: "snaakey" <snaakey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/bird: rename bird2 to bird, switch to bird3 by default
Date: Sat, 01 Feb 2025 08:43:21 +0000
Message-ID: <366190.rc1938232297@nixpkgs.nixlore.dev>
In-Reply-To: <366190.rc1915465166@nixpkgs.nixlore.dev>
References: <366190@nixpkgs.nixlore.dev> <366190.rc1915465166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366190#discussion_r1938232297
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bird.nix b/nixos/modules/services/networking/bird.nix
> @@ -68,36 +69,38 @@ in
>    };
>  
>    imports = [
> -    (lib.mkRemovedOptionModule [ "services" "bird" ] "Use services.bird2 instead")
> -    (lib.mkRemovedOptionModule [ "services" "bird6" ] "Use services.bird2 instead")
> +    (lib.mkRemovedOptionModule [ "services" "bird2" ]

> Why not use mkRenamedOptionModule and make package depending on stateVersion?

Letting the Package depend on `stateVersion` is a horrible idea since all changes are completely config related and `mkRenamedOptionModule` won't tell users that changing this will implicitly also update to the newest major version of bird. In my opinion it should only be used for stuff that effects _system state_ that cannot be controlled by the config directly. Letting stuff depend on `stateVersion` is mostly implicit and silent which is just a nightmare. Really `stateVersion` should only be used if there is no other option in my imo.
