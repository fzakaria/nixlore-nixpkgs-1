From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx: init module
Date: Tue, 19 Nov 2024 16:53:37 +0000
Message-ID: <352300.rc1848722089@nixpkgs.nixlore.dev>
In-Reply-To: <352300.rc1823758214@nixpkgs.nixlore.dev>
References: <352300@nixpkgs.nixlore.dev> <352300.rc1823758214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352300#discussion_r1848722089
X-GitHub-Login: JohnRTitor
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

So what would be the appropriate way to check if the kernel has SCX support?

https://github.com/NixOS/nixpkgs/pull/352300/files#diff-999da5c78431b99032ddb89d748beb2fcce2d46ea5a95fb5195cdec042dde310R86
```
systemd unitConfig.ConditionPathIsDirectory = "/sys/kernel/sched_ext";
```
this prevents the service from starting under an unsupported kernel, but it's a runtime check not a config eval time check. Would this be enough?
