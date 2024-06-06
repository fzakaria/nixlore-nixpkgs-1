From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox guest module: `draganddrop` became `dragAndDrop`
Date: Thu, 06 Jun 2024 22:24:58 +0000
Message-ID: <317756.rc1630337976@nixpkgs.nixlore.dev>
In-Reply-To: <317756.rc1629685058@nixpkgs.nixlore.dev>
References: <317756@nixpkgs.nixlore.dev> <317756.rc1629685058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317756#discussion_r1630337976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
> @@ -32,6 +32,12 @@ let
>  in
>  {
>    ###### interface
> +  imports = [
> +    (mkRenamedOptionModule
> +      [ "virtualisation" "virtualbox" "guest" "draganddrop" ]
> +      [ "virtualisation" "virtualbox" "guest" "dragAndDrop" ]
> +    )

When you have a few of those, it is always easier to write them into one line
