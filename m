From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/bird: rename bird2 to bird, switch to bird3 by default
Date: Mon, 03 Feb 2025 20:29:33 +0000
Message-ID: <366190.rc1939984116@nixpkgs.nixlore.dev>
In-Reply-To: <366190.rc1915465166@nixpkgs.nixlore.dev>
References: <366190@nixpkgs.nixlore.dev> <366190.rc1915465166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366190#discussion_r1939984116
X-GitHub-Login: herbetom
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

@MarcelCoding I think that would be more appropiate if we would expect there to be a "bird4" rather shortly. But if that ever happens i would expect it to be quite a few years. After all, bird3 was released 7 years (and 6 days) after bird 2.0.0 and another somewhat breaking release (bird 2 to 3 doesn't even neccearily really have to cause any issues) is probably also going to be quite some time away.
Further i would expect the EOL of bird2 to happen quicker then it was the case with bird1 (~6 years after 2.0.0) as there shouldn't be that much of a difference and upgrade hassle.

My current best guess is therefore that there will be at least a couple of years where only bird3 will be supported. (But of course who knows ...).

Accordingly i think we should just set bird3 as the default and if there is ever the need to bump that we can still nag people to set something or just bump it and only complain if checkConfig isn't true or whatever. But that is something i would decide only once we know what the breaking changes of (currenlty completely hypothetical) bird4 are.
