From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handheld-daemon: 3.6.1 -> 3.7.0
Date: Wed, 04 Dec 2024 22:32:40 +0000
Message-ID: <361364.rc1870369209@nixpkgs.nixlore.dev>
In-Reply-To: <361364.patch.2cf68f2bf376@nixpkgs.nixlore.dev>
References: <361364@nixpkgs.nixlore.dev> <361364.patch.2cf68f2bf376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361364#discussion_r1870369209
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -1,35 +1,35 @@
> [...]
> +    pyserial
>      pyyaml
>      rich
>      setuptools
> -    toybox
>      xlib
> -    pyserial
> -    lsof

Please do not remove kmod and lsof from the dependencies, handheld-daemon uses them [here](https://github.com/hhd-dev/hhd/blob/c664e1530301a893648e6b09b6d1bc7b41568197/src/hhd/controller/physical/imu.py#L445) and [here](https://github.com/hhd-dev/hhd/blob/c664e1530301a893648e6b09b6d1bc7b41568197/src/hhd/plugins/overlay/x11.py#L136) respectively
