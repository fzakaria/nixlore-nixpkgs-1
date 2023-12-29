From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: convert extraConfig to freeform type
Date: Fri, 29 Dec 2023 18:52:27 +0000
Message-ID: <277019.rc1438372762@nixpkgs.nixlore.dev>
In-Reply-To: <277019.rc1437841440@nixpkgs.nixlore.dev>
References: <277019@nixpkgs.nixlore.dev> <277019.rc1437841440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277019#discussion_r1438372762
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

As mentioned in the other thread, I don't compat is broken. toJSONs would become superfluous with this but they'd still work; they're just strings.
