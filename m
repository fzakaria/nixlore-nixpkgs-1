From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpu-screen-recorder: unstable-2024-07-05 -> 4.1.2
Date: Sun, 18 Aug 2024 08:40:50 +0000
Message-ID: <335546.rc1720925712@nixpkgs.nixlore.dev>
In-Reply-To: <335546.patch.6a565a077f6b@nixpkgs.nixlore.dev>
References: <335546@nixpkgs.nixlore.dev> <335546.patch.6a565a077f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335546#discussion_r1720925712
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
> @@ -34,6 +34,8 @@ in {
>        capabilities = "cap_sys_nice+ep";
>        source = "${package}/bin/gpu-screen-recorder";
>      };
> +
> +    environment.etc."modprobe.d/gsr-nvidia.conf".source = "${package}/lib/modprobe.d/gsr-nvidia.conf";

I just need a confirmation here, it seems like nixpkgs makes no attempt to automatically link any files from a packages `lib/modprobe.d` and `etc/modprobe.d` to the systems `/run/modprobe.d` or `/etc/modprobe.d`, correct?
