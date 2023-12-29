From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: convert extraConfig to freeform type
Date: Fri, 29 Dec 2023 09:38:33 +0000
Message-ID: <277019.rc1438117172@nixpkgs.nixlore.dev>
In-Reply-To: <277019.rc1437841440@nixpkgs.nixlore.dev>
References: <277019@nixpkgs.nixlore.dev> <277019.rc1437841440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277019#discussion_r1438117172
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -160,9 +163,10 @@ in
>        description = lib.mdDoc "Web interface port.";
>      };
>  
> -    # FIXME this should become an RFC42-style settings attr
> -    extraConfig = mkOption {
> -      type = types.attrs;
> +    settings = mkOption {

Even if we didn't explicitly decide on the name in RFC42 (IMHO, it's more than an implicit decision), this style of option is called `settings` all over Nixpkgs. I see no reason to do it differently here.
