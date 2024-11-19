From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx: init module
Date: Tue, 19 Nov 2024 16:26:09 +0000
Message-ID: <352300.rc1848677566@nixpkgs.nixlore.dev>
In-Reply-To: <352300.rc1823758214@nixpkgs.nixlore.dev>
References: <352300@nixpkgs.nixlore.dev> <352300.rc1823758214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352300#discussion_r1848677566
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx.nix b/nixos/modules/services/scheduling/scx.nix
> @@ -0,0 +1,108 @@
> [...]
> +      };
> +
> +      wantedBy = [ "multi-user.target" ];
> +    };
> +
> +    # Kernel should at least be built with the following options
> +    system.requiredKernelConfig = with config.lib.kernelConfig; [
> +      (isYes "SCHED_CLASS_EXT")

This option has no effect for quite a while now since we now have "features" rather than kerne config. So there is actually no point in adding this. The other instances of this config can be dropped from nixpkgs as well.
