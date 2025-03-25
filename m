From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs-cluster: init
Date: Tue, 25 Mar 2025 08:41:00 +0000
Message-ID: <292290.rc2011588401@nixpkgs.nixlore.dev>
In-Reply-To: <292290.rc2011528053@nixpkgs.nixlore.dev>
References: <292290@nixpkgs.nixlore.dev> <292290.rc2011528053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292290#discussion_r2011588401
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
> @@ -0,0 +1,136 @@
> [...]
> +{
> +  options = {
> +
> +    services.ipfs-cluster = {
> +
> +      enable = lib.mkEnableOption "Pinset orchestration for IPFS - requires ipfs daemon to be useful";
> +
> +      user = lib.mkOption {

There's also an assertion for this
```nix
    assertions = [ 
      {   
        assertion = cfg.enable -> config.services.kubo.enable;
        message = "ipfs-cluster requires ipfs - configure and enable services.kubo";
      }   
    ];
```
