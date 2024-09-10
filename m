From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsmasq: remove deprecated option "extraConfig"
Date: Tue, 10 Sep 2024 07:29:54 +0000
Message-ID: <335957.rc1751413421@nixpkgs.nixlore.dev>
In-Reply-To: <335957.patch.bd326c2ffdb5@nixpkgs.nixlore.dev>
References: <335957@nixpkgs.nixlore.dev> <335957.patch.bd326c2ffdb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335957#discussion_r1751413421
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
> @@ -23,20 +23,15 @@ let
> [...]
>  
>  in
>  
>  {
>  
>    imports = [
>      (mkRenamedOptionModule [ "services" "dnsmasq" "servers" ] [ "services" "dnsmasq" "settings" "server" ])
> +    (mkRemovedOptionModule [ "services" "dnsmasq" "extraConfig" ] "This option is replaced by `services.dnsmasq.settings`")

nit:
```suggestion
    (mkRemovedOptionModule [ "services" "dnsmasq" "extraConfig" ] "This option has been replaced by `services.dnsmasq.settings`")
```
