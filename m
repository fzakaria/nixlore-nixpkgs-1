From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: nixos/openthread-border-router
Date: Fri, 27 Jun 2025 01:30:56 +0000
Message-ID: <417435.rc2170472751@nixpkgs.nixlore.dev>
In-Reply-To: <417435.patch.8879a065d772@nixpkgs.nixlore.dev>
References: <417435@nixpkgs.nixlore.dev> <417435.patch.8879a065d772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417435#discussion_r2170472751
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router/default.nix b/nixos/modules/services/home-automation/openthread-border-router/default.nix
> @@ -0,0 +1,313 @@
> [...]
> +          ${lib.getExe pkgs.expect} -f  ${./openthread-border-router-setup.exp} ${otctl} ${dataset.networkName} ${dataset.panID} ${dataset.extendedPanID} ${
> +            if dataset.networkKeyFile == null then "null" else dataset.networkKeyFile
> +          } ${dataset.commissionerCredentialFile} ${dataset.meshLocalPrefix} ${dataset.channelMask} ${builtins.toString dataset.channel} ${builtins.toString dataset.wakeUpChannel} ${dataset.threadDomain}
> +        '';
> +          path = [
> +            otbr
> +            pkgs.ipset
> +            pkgs.iptables

The standard nixos firewall defaults to nftables. I assume otbr wants the iptables wrapper and that is why we are using passing it? If not this should be rewritten in nft.
