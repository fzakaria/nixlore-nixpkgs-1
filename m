From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Thu, 13 Mar 2025 23:21:50 +0000
Message-ID: <380731.rc1994421486@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc1994375509@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc1994375509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r1994421486
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -0,0 +1,89 @@
> [...]
> +        '';
> +
> +        EnvironmentFile = cfg.environmentFile;
> +
> +        DynamicUser = true;
> +        LockPersonality = true;
> +        NoNewPrivileges = true;
> +        PrivateDevices = true;

Hmm, it could be a trick if some users decide to use only `environmentFile` (which I don't think we can handle). I'm also hesitant to create dedicated `gpu` switch (but maybe that is the way?). WDYT
