From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/umurmur: init
Date: Thu, 06 Mar 2025 16:28:08 +0000
Message-ID: <387580.rc1983688462@nixpkgs.nixlore.dev>
In-Reply-To: <387580.patch.095da00b2d97@nixpkgs.nixlore.dev>
References: <387580@nixpkgs.nixlore.dev> <387580.patch.095da00b2d97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387580#discussion_r1983688462
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/umurmur.nix b/nixos/modules/services/networking/umurmur.nix
> @@ -0,0 +1,241 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    networking.firewall = lib.mkIf cfg.openFirewall {
> +      allowedTCPPorts = [ cfg.port ];
> +      allowedUDPPorts = [ cfg.port ];
> +    };
> +
> +    systemd.services.umurmur = {
> +      description = "uMurmur Chat Server";

```suggestion
      description = "uMurmur Mumble Server";
```
