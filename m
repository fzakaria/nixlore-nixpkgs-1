From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/umurmur: init
Date: Thu, 06 Mar 2025 15:28:09 +0000
Message-ID: <387580.rc1983568366@nixpkgs.nixlore.dev>
In-Reply-To: <387580.patch.095da00b2d97@nixpkgs.nixlore.dev>
References: <387580@nixpkgs.nixlore.dev> <387580.patch.095da00b2d97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387580#discussion_r1983568366
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/umurmur.nix b/nixos/modules/services/networking/umurmur.nix
> @@ -0,0 +1,241 @@
> [...]
> +      allowedUDPPorts = [ cfg.port ];
> +    };
> +
> +    systemd.services.umurmur = {
> +      description = "uMurmur Chat Server";
> +      wants = [ "network.target" ];
> +      after = [ "network.target" ];
> +      wantedBy = [ "default.target" ];

```suggestion
      wantedBy = [ "multi-user.target" ];
```
