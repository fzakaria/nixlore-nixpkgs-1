From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/bird: rename bird2 to bird, switch to bird3 by default
Date: Fri, 07 Feb 2025 13:12:06 +0000
Message-ID: <366190.rc1946505442@nixpkgs.nixlore.dev>
In-Reply-To: <366190.rc1915465166@nixpkgs.nixlore.dev>
References: <366190@nixpkgs.nixlore.dev> <366190.rc1915465166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366190#discussion_r1946505442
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

> Letting the Package depend on stateVersion is a horrible idea since all changes are completely config related and mkRenamedOptionModule won't tell users that changing this will implicitly also update to the newest major version of bird.

This refers to what? `stateVersion`? Anyone changing stateVersion in their config better knows what they are doing and *is* completely on its own. It is not a supported scenario and completely unsupported.

> If we were to just pin the package there still would be changes:
>
> The name of the systemd service
> The user/group as which it's executed
> the location of the config file
> For most Users this probably isn't relevant, but changing those still could break something somewhere.
> One could now attempt to pin all of those values to the stateVersion but that appears to me like enormous complexicty and a testing and validation nightmare going forward.

That's a fair and the first valid point in this thread. Especially the systemd service name and groups easily get into conflict with secrets.
