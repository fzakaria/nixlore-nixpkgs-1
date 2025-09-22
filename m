From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Mon, 22 Sep 2025 17:00:26 +0000
Message-ID: <398587.rc2369443927@nixpkgs.nixlore.dev>
In-Reply-To: <398587.patch.87882c1e3eb9@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.patch.87882c1e3eb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2369443927
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall-iptables.nix b/nixos/modules/services/networking/firewall-iptables.nix
> @@ -336,6 +332,8 @@ in
>  
>      networking.firewall.checkReversePath = lib.mkIf (!kernelHasRPFilter) (lib.mkDefault false);
>  
> +    environment.systemPackages = [ pkgs.nixos-firewall-tool ];

Could this be causing the rebuild of the entire test suite? As well as [this](https://github.com/NixOS/nixpkgs/pull/398587/files#diff-4851918d2a7f75db0a4998bf51cdb5c5a879c5eb0413e4ba9de75a27ec6f5b8dR82) change?
