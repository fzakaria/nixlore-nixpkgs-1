From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Tue, 25 Jun 2024 01:00:38 +0000
Message-ID: <316975.rc1651820451@nixpkgs.nixlore.dev>
In-Reply-To: <316975.rc1651318734@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev> <316975.rc1651318734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#discussion_r1651820451
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -0,0 +1,137 @@
> [...]
> +      # cap_sys_nice needed for asynchronous reprojection
> +      capabilities = "cap_sys_nice+eip";
> +      source = getExe' cfg.package "wivrn-server";
> +    };
> +
> +    systemd.user = {
> +      services.wivrn = {
> +        description = "WiVRn XR runtime service module";

The goal is to provide the minimum attack surface, but even a 5 is *much* better compared to a 9.8. I would consider that more than enough hardening for a new nixpkgs module.
