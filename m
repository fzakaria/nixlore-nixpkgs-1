From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-server: init module
Date: Mon, 08 Jan 2024 08:35:03 +0000
Message-ID: <272501.rc1444287081@nixpkgs.nixlore.dev>
In-Reply-To: <272501.patch.65544c693b19@nixpkgs.nixlore.dev>
References: <272501@nixpkgs.nixlore.dev> <272501.patch.65544c693b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272501#discussion_r1444287081
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/rustdesk-server.nix b/nixos/modules/services/monitoring/rustdesk-server.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +    openFirewall = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Open the connection ports.
> +        TCP (${lib.concatStringsSep ", " (map builtins.toString TCPPorts)})
> +        UDP (${lib.concatStringsSep ", " (map builtins.toString UDPPorts)})

nit: `toString` can be directly accessed

```suggestion
        TCP (${lib.concatStringsSep ", " (map toString TCPPorts)})
        UDP (${lib.concatStringsSep ", " (map toString UDPPorts)})
```
