From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx: init module
Date: Wed, 30 Oct 2024 16:07:23 +0000
Message-ID: <352300.rc1822945876@nixpkgs.nixlore.dev>
In-Reply-To: <352300.rc1822822684@nixpkgs.nixlore.dev>
References: <352300@nixpkgs.nixlore.dev> <352300.rc1822822684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352300#discussion_r1822945876
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx.nix b/nixos/modules/services/scheduling/scx.nix
> @@ -0,0 +1,109 @@
> [...]
> +        Generally, each scheduler has its own set of options. and they are
> +        incompatible with each other.
> +        :::
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {

I am not finding any result when I look up `requiredKernelFeatures` in across Nixpkgs, perhaps you mean `requiredKernelConfig`?

I suppose this would work?
```nix
  system.requiredKernelConfig = with config.lib.kernelConfig; [
    (isYes "SCHED_CLASS_EXT")
    (isYes "BPF")
  ];
```
