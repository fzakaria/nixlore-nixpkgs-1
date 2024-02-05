From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Mon, 05 Feb 2024 08:55:54 +0000
Message-ID: <286172.rc1477848609@nixpkgs.nixlore.dev>
In-Reply-To: <286172.patch.91d9c159da33@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev> <286172.patch.91d9c159da33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#discussion_r1477848609
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -195,15 +202,16 @@ in {
> [...]
>              The port to listen for HTTP(S) requests on.
>            '';
>          };
>  
>          bind_addresses = mkOption {
> -          type = types.listOf types.str;
> +          type = types.nullOr (types.listOf types.str);
>            default = [

```suggestion
          default = if config.path != null then null else [
```

This would remove the default bind addresses from a listener when a path is configured which in turn would allow asserting that all listeners have either bind addresses or a path configured but not both.
