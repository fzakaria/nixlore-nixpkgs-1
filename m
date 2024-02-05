From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Mon, 05 Feb 2024 16:37:09 +0000
Message-ID: <286172.rc1478534370@nixpkgs.nixlore.dev>
In-Reply-To: <286172.rc1478495079@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev> <286172.rc1478495079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#discussion_r1478534370
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -234,17 +293,29 @@ in {
> [...]
> -          default = !workerContext;
> +          type = types.nullOr types.bool;
> +          default = if config.path != null then
> +            null
> +          else
> +            !workerContext;
> +          defaultText = ''
> +            Enabled, unless the listener is the main instance listener, or it is configured with a UNIX domain socket path.

Applied
