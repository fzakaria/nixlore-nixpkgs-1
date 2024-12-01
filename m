From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/juicefs: init
Date: Sun, 01 Dec 2024 20:42:02 +0000
Message-ID: <355879.rc1865009508@nixpkgs.nixlore.dev>
In-Reply-To: <355879.patch.bdeaa25c1744@nixpkgs.nixlore.dev>
References: <355879@nixpkgs.nixlore.dev> <355879.patch.bdeaa25c1744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355879#discussion_r1865009508
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/juicefs.nix b/nixos/modules/services/network-filesystems/juicefs.nix
> @@ -0,0 +1,200 @@
> [...]
> +            ]
> +            ++ lib.optional (volume.accessKey != "") "ACCESS_KEY=${volume.accessKey}"
> +            ++ lib.optional (volume.secretKey != "") "SECRET_KEY=${volume.secretKey}";
> +
> +          # Initialize the volume if needed
> +          ExecStartPre = pkgs.writeShellScript "juicefs-init-${name}" ''
> +            set -e
> +            export PATH="${pkgs.coreutils}/bin:$PATH"

Place this in the `path` option of the service. e.g. `systemd.service."foo".path = [ pkgs.coreutils ];

But aside from that, what part of coreutils do you need, and I'm not mistaken coreutils are already in the PATH of every unit?
