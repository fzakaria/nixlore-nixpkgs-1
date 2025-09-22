From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Mon, 22 Sep 2025 17:07:58 +0000
Message-ID: <398587.rc2369471037@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2369443927@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2369443927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2369471037
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall-iptables.nix b/nixos/modules/services/networking/firewall-iptables.nix
> @@ -336,6 +332,8 @@ in
>  
>      networking.firewall.checkReversePath = lib.mkIf (!kernelHasRPFilter) (lib.mkDefault false);
>  
> +    environment.systemPackages = [ pkgs.nixos-firewall-tool ];

Probably not.  Before they are always installed, and they still are after the changes.  It will not be installed only if you use the firewalld backend.
