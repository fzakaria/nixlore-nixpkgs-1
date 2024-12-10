From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Tue, 10 Dec 2024 18:30:53 +0000
Message-ID: <357523.rc1878623882@nixpkgs.nixlore.dev>
In-Reply-To: <357523.patch.63f92758b14a@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev> <357523.patch.63f92758b14a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#discussion_r1878623882
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/hot-resize.nix b/nixos/modules/services/system/hot-resize.nix
> @@ -0,0 +1,84 @@
> [...]
> +        ExecStart = pkgs.writeShellScript "resize-fs" ''
> +          ${lib.getExe' pkgs.parted "partprobe"}
> +
> +          DISK=$(echo ${cfg.device} | sed 's/[0-9]*$//')
> +          PART_NUM=$(echo ${cfg.device} | grep -o '[0-9]*$')
> +
> +          echo "Growing partition..."
> +          ${lib.getExe' pkgs.cloud-utils "growpart"} $DISK $PART_NUM || true

I am concerned about the use of `|| true` here. Why do we expect this to fail? Considering how dangerous disk operations are, I'd rather have a more robust system here.
