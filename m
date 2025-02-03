From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/bird: rename bird2 to bird, switch to bird3 by default
Date: Mon, 03 Feb 2025 19:41:31 +0000
Message-ID: <366190.rc1939930536@nixpkgs.nixlore.dev>
In-Reply-To: <366190.rc1915465166@nixpkgs.nixlore.dev>
References: <366190@nixpkgs.nixlore.dev> <366190.rc1915465166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366190#discussion_r1939930536
X-GitHub-Login: MarcelCoding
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

Alternatively, one could just omit the package option and force the user to explicit chose the package and thereby the version. The MySQL module is doing that to force the choice between MySQL and MariaDB.

Of course if a backport to 24.11 should happen, the remove of the package option should not be part of that.
