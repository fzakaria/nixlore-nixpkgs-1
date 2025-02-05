From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sing-box: harden systemd service
Date: Wed, 05 Feb 2025 00:22:38 +0000
Message-ID: <379316.rc1942083857@nixpkgs.nixlore.dev>
In-Reply-To: <379316.rc1940977550@nixpkgs.nixlore.dev>
References: <379316@nixpkgs.nixlore.dev> <379316.rc1940977550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379316#discussion_r1942083857
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sing-box.nix b/nixos/modules/services/networking/sing-box.nix
> @@ -72,6 +72,31 @@ in
>            ""
>            "${lib.getExe cfg.package} -D \${STATE_DIRECTORY} -C \${RUNTIME_DIRECTORY} run"
>          ];
> +
> +        # Hardening

Upstream's systemd flie already has `CapabilityBoundingSet` set. Enabled DynamicUser.
