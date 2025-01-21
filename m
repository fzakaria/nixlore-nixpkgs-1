From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/bird: rename bird2 to bird, switch to bird3 by default
Date: Tue, 21 Jan 2025 14:17:36 +0000
Message-ID: <366190.rc1923811693@nixpkgs.nixlore.dev>
In-Reply-To: <366190.rc1915465166@nixpkgs.nixlore.dev>
References: <366190@nixpkgs.nixlore.dev> <366190.rc1915465166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366190#discussion_r1923811693
X-GitHub-Login: SuperSandro2000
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

> Depending on `stateVersion` is strange as the user has to handle the change anyways and the added `package` option seems to be enough.

If we are using mkRenamedOptionModule and depend on stateVersion then a user doesn't have to do anything immediately and things just continue to work.

If we do it like the current proposal, any user using any of bird has to rename everything and set package to just have their setup continue to work OR migrate to bird3. Both variants are arguable bad in the sight of a "I'll fix the warning later" option.

> because its not renamed but actually changed in this case.

No, you're wrong. If we depend on stateVersion like in many other modules eg: nextcloud or postgresql then there is no change.

> having a general services.bird makes more sense in the first place

Yep but that is not my point.
