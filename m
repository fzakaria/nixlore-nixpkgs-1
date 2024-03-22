From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thanos: Added grpc-compression option
Date: Fri, 22 Mar 2024 11:37:54 +0000
Message-ID: <296759.rc1535445467@nixpkgs.nixlore.dev>
In-Reply-To: <296759.patch.50fcbfbe26ef@nixpkgs.nixlore.dev>
References: <296759@nixpkgs.nixlore.dev> <296759.patch.50fcbfbe26ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296759#discussion_r1535445467
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/thanos.nix b/nixos/modules/services/monitoring/thanos.nix
> @@ -642,6 +646,10 @@ let
>  
>      receive = params.common cfg.receive // params.objstore cfg.receive // {
>  
> +      grpc-compression = mkParam types.str ''
> +        Compression algorithm to use for gRPC requests to other clients.

```suggestion
        Compression algorithm to use for gRPC requests to other receivers.
```

To be consistent with the Thanos documentation on the query subcommand.
What do you think?
