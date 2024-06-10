From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-alloy: add NixOS module
Date: Mon, 10 Jun 2024 09:53:20 +0000
Message-ID: <318306.rc1632975321@nixpkgs.nixlore.dev>
In-Reply-To: <318306.rc1632919628@nixpkgs.nixlore.dev>
References: <318306@nixpkgs.nixlore.dev> <318306.rc1632919628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318306#discussion_r1632975321
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana-alloy.nix b/nixos/modules/services/monitoring/grafana-alloy.nix
> @@ -0,0 +1,80 @@
> [...]
> +    };
> +
> +    extraFlags = mkOption {
> +      type = with lib.types; listOf str;
> +      default = [ ];
> +      example = [ "--server.http.listen-addr=127.0.0.1:12346" "-disable-reporting" ];
> +      description = ''
> +        Extra command-line flags passed to {command}`grafana-alloy run`.

This applies additional markup to binaries / commands to execute, see other examples in the NixOS module system.

Unfortunately it's not documented in https://nixos.org/manual/nixos/unstable/#chap-contributing (hah, how meta!), but that's out of scope for this PR.
