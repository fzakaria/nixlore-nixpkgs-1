From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nebula: add CAP_NET_BIND_SERVICE when lighthouse node serves DNS
Date: Sun, 17 Nov 2024 06:50:02 +0000
Message-ID: <353665.rc1845309329@nixpkgs.nixlore.dev>
In-Reply-To: <353665.patch.40567b6b8ddc@nixpkgs.nixlore.dev>
References: <353665@nixpkgs.nixlore.dev> <353665.patch.40567b6b8ddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353665#discussion_r1845309329
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -210,6 +210,11 @@ in
>              ''
>              settings
>            );
> +        capabilities = concatStringsSep " " ([
> +          "CAP_NET_ADMIN"
> +        ] ++ (optionals (settings.lighthouse.serve_dns or false) [

This condition should probably be:
```
let
  nebulaPort = settings.listen.port;
  dnsPort = if (settings.lighthouse.serve_dns or false) then settings.lighthouse.dns.port or -1 else -1;
in nebulaPort > 0 && nebulaPort < 1024 || dnsPort > 0 && dnsPort < 1024;
```
Do you mind adding `services.nebula.networks.<name>.dns.{enable,port,host}` as well? The port should likely default to 5353 so we don't need the extra capability.
