From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Sat, 26 Oct 2024 07:05:06 +0000
Message-ID: <348588.rc1817704093@nixpkgs.nixlore.dev>
In-Reply-To: <348588.patch.80ea320fe72b@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev> <348588.patch.80ea320fe72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#discussion_r1817704093
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
> @@ -0,0 +1,125 @@
> [...]
> +      description = "Swapspace, a dynamic swap space manager";
> +      serviceConfig = {
> +        ExecStart = [
> +          ""
> +          "${lib.getExe cfg.package} -c ${configFile} ${utils.escapeSystemdExecArgs cfg.extraArgs}"
> +        ];
> +      };
> +    };

I think we only need `wantedBy` and `ExecStart` here. Everything else should be taken automatically from the upstream unit file.
I don't see a good reason to duplicate all this information, it adds to the maintenance burden of having to keep these things in sync with the upstream unit.
