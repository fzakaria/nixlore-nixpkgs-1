From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paretosecurity: 0.0.96 -> 0.1.3
Date: Thu, 03 Apr 2025 19:44:17 +0000
Message-ID: <395837.rc2027633892@nixpkgs.nixlore.dev>
In-Reply-To: <395837.patch.3c6b1cf6f60d@nixpkgs.nixlore.dev>
References: <395837@nixpkgs.nixlore.dev> <395837.patch.3c6b1cf6f60d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395837#discussion_r2027633892
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/paretosecurity.nix b/nixos/modules/services/security/paretosecurity.nix
> @@ -24,13 +24,27 @@
> [...]
> +    # In NixOS, systemd services are configured with minimal PATH. However,
> +    # paretosecurity helper looks for installed software to do its job, so
> +    # it needs the full system PATH. For example, it runs `iptables` to see if
> +    # firewall is configured. And it looks for various password managers to see
> +    # if one is installed.
> +    # The `paretosecurity-user` timer service that is configured lower has
> +    # the same need.
> +    systemd.services.paretosecurity.serviceConfig.Environment = [

@arianvp: would you suggest doing this in a different way?
