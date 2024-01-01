From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: remove network-interfaces.target
Date: Mon, 01 Jan 2024 00:18:07 +0000
Message-ID: <272169.rc1438942648@nixpkgs.nixlore.dev>
In-Reply-To: <272169.patch.c0ef1f947903@nixpkgs.nixlore.dev>
References: <272169@nixpkgs.nixlore.dev> <272169.patch.c0ef1f947903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272169#discussion_r1438942648
X-GitHub-Login: ElvishJerricco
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

This assertion is very confusingly written. Why is there a `concatLists` for a list with a single element? Why is it mapping a list made with `optional` to an assertion with `assertion = false` instead of just putting the condition in the `assertion` field?
