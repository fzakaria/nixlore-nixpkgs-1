From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: remove network-interfaces.target
Date: Fri, 12 Jan 2024 16:13:45 +0000
Message-ID: <272169.rc1450659438@nixpkgs.nixlore.dev>
In-Reply-To: <272169.rc1438942648@nixpkgs.nixlore.dev>
References: <272169@nixpkgs.nixlore.dev> <272169.rc1438942648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272169#discussion_r1450659438
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -451,6 +451,21 @@ in
> [...]
>  
> +    assertions = concatLists (
> +      mapAttrsToList
> +        (name: service:
> +          map (message: {
> +            assertion = false;
> +            inherit message;
> +          }) (concatLists [

Any further objections? @ElvishJerricco
