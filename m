From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Mon, 24 Jun 2024 19:13:21 +0000
Message-ID: <316975.rc1651506247@nixpkgs.nixlore.dev>
In-Reply-To: <316975.rc1651318734@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev> <316975.rc1651318734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#discussion_r1651506247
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

Nixpkgs packages try to minimally deviate from upstream. *NixOS* (i.e. Nixpkgs modules) doesn't, and systemd hardening options are actually explicitly called out as one of the things that are frequently adjusted: https://discourse.nixos.org/t/re-tensions-between-upstream-developers-and-package-maintainers/19556/6?u=pandapip1

> Not to drag this too far off the original topic, but to provide a concrete example of when our software diverges from upstream please see any of our systemd services that include a ton of hardening that upstream does not. Many hardening options can significantly impact behavior of software and usually our testing includes one person saying “these hardening options worked for me :man_shrugging:”.
