From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: remove network-interfaces.target
Date: Sun, 14 Jan 2024 22:16:21 +0000
Message-ID: <272169.rc1451813391@nixpkgs.nixlore.dev>
In-Reply-To: <272169.rc1438942648@nixpkgs.nixlore.dev>
References: <272169@nixpkgs.nixlore.dev> <272169.rc1438942648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272169#discussion_r1451813391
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

I still think this was extremely weirdly written and should have been cleaned up, but I wasn't going to block the PR on it
