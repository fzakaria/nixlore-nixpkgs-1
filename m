From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-sliding-sync: rename, init dendrite
Date: Fri, 29 Dec 2023 17:47:33 +0000
Message-ID: <276407.rc1438353378@nixpkgs.nixlore.dev>
In-Reply-To: <276407.patch.e8e5c07ad0b7@nixpkgs.nixlore.dev>
References: <276407@nixpkgs.nixlore.dev> <276407.patch.e8e5c07ad0b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276407#discussion_r1438353378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-sliding-sync.nix b/nixos/modules/services/matrix/matrix-sliding-sync.nix
> @@ -1,10 +1,17 @@
> [...]
>  in
>  {
> -  options.services.matrix-synapse.sliding-sync = {
> +  imports = [
> +    (lib.mkRenamedOptionModule
> +      [ "services" "matrix-synapse" "sliding-sync" ]
> +      [ "services" "matrix-sliding-sync" ]
> +    )

```suggestion
    (lib.mkRenamedOptionModule [ "services" "matrix-synapse" "sliding-sync" ] [ "services" "matrix-sliding-sync" ])
```

nit
