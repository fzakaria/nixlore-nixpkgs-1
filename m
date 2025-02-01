From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] g3proxy: init at 1.10.4
Date: Sat, 01 Feb 2025 13:52:36 +0000
Message-ID: <378059.rc1938279538@nixpkgs.nixlore.dev>
In-Reply-To: <378059.patch.f0652b5dff0f@nixpkgs.nixlore.dev>
References: <378059@nixpkgs.nixlore.dev> <378059.patch.f0652b5dff0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378059#discussion_r1938279538
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/g3proxy.nix b/nixos/modules/services/networking/g3proxy.nix
> @@ -0,0 +1,93 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.g3proxy = {
> +      description = "g3proxy server";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];

This is not needed:

```suggestion
```

See https://systemd.io/NETWORK_ONLINE/
