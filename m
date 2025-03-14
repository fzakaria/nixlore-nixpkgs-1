From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Fri, 14 Mar 2025 12:06:59 +0000
Message-ID: <380731.rc1995437701@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc1994375509@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc1994375509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r1995437701
X-GitHub-Login: arunoruto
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

> Hmm, it could be a trick if some users decide to use only `environmentFile` (which I don't think we can handle). I'm also hesitant to create dedicated `gpu` switch (but maybe that is the way?). WDYT

The options are:
1. Remove the option if it isn't critical. Maybe you can explain why you added it since it wasn't present in the default systemd config provided by beszel.
2. Remove the env file option and only provide the env option. Look if the GPU attribute is provided, and if it is, check if it is `true` or `"true"`.
   - Maybe document that the `GPU` attribute needs to be capitalized here, if implemented.
   - This is much more complicated, but if the option is critical, we could keep it :)
