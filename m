From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-sliding-sync: rename, init dendrite
Date: Sun, 24 Dec 2023 11:48:28 +0000
Message-ID: <276407.rc1435811575@nixpkgs.nixlore.dev>
In-Reply-To: <276407.patch.e8e5c07ad0b7@nixpkgs.nixlore.dev>
References: <276407@nixpkgs.nixlore.dev> <276407.patch.e8e5c07ad0b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276407#discussion_r1435811575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-sliding-sync.nix b/nixos/modules/services/matrix/matrix-sliding-sync.nix
> @@ -1,10 +1,18 @@
> [...]
> -  cfg = config.services.matrix-synapse.sliding-sync;
> +  cfg = config.services.matrix-sliding-sync;
>  in
>  {
> -  options.services.matrix-synapse.sliding-sync = {
> +  imports = [
> +      (lib.mkRenamedOptionModuleWith {
> +        sinceRelease = 2405;

We don't do renames based on stateVersion and there is no reason to do so
