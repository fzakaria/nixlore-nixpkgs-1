From: "sinanmohd" <sinanmohd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-sliding-sync: rename, init dendrite
Date: Wed, 27 Dec 2023 02:47:35 +0000
Message-ID: <276407.rc1436706354@nixpkgs.nixlore.dev>
In-Reply-To: <276407.rc1436602665@nixpkgs.nixlore.dev>
References: <276407@nixpkgs.nixlore.dev> <276407.rc1436602665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276407#discussion_r1436706354
X-GitHub-Login: sinanmohd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-sliding-sync.nix b/nixos/modules/services/matrix/matrix-sliding-sync.nix
> @@ -1,10 +1,18 @@
> [...]
>  {
> -  options.services.matrix-synapse.sliding-sync = {
> +  imports = [
> +      (lib.mkRenamedOptionModuleWith {
> +        sinceRelease = 2405;
> +        from = [ "services" "matrix-synapse" "sliding-sync" ];
> +        to = [ "services" "matrix-sliding-sync" ];
> +      })

I've updated my branch.
