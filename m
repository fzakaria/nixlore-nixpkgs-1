From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: convert extraConfig to freeform type
Date: Fri, 29 Dec 2023 21:58:47 +0000
Message-ID: <277019.rc1438424338@nixpkgs.nixlore.dev>
In-Reply-To: <277019.rc1437841440@nixpkgs.nixlore.dev>
References: <277019@nixpkgs.nixlore.dev> <277019.rc1437841440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277019#discussion_r1438424338
X-GitHub-Login: dotlambda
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

> So we can use mkRenamedOption

In that case we also don't break existing configs but just display a warning, right?
