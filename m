From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/bird: rename bird2 to bird, switch to bird3 by default
Date: Sun, 19 Jan 2025 15:52:36 +0000
Message-ID: <366190.rc1921583341@nixpkgs.nixlore.dev>
In-Reply-To: <366190.rc1915465166@nixpkgs.nixlore.dev>
References: <366190@nixpkgs.nixlore.dev> <366190.rc1915465166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366190#discussion_r1921583341
X-GitHub-Login: fooker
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

Using `mkRenamedOptionModule` is arguable but it can not give a custom user message.
Depending on `stateVersion` is strange as the user has to handle the change anyways and the added `package` option seems to be enough.
