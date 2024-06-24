From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Mon, 24 Jun 2024 21:22:20 +0000
Message-ID: <316975.rc1651645354@nixpkgs.nixlore.dev>
In-Reply-To: <316975.rc1651318734@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev> <316975.rc1651318734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#discussion_r1651645354
X-GitHub-Login: PassiveLemon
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

How secure do we want the service to be? I did a bit of reading and got the security from like a 9.8 down to a 5 in systemd-analyze security, all while still being functional. I could get it even lower but is it that important?
