From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init grist core at 1.5.1
Date: Fri, 14 Mar 2025 15:44:08 +0000
Message-ID: <376176.rc1995805895@nixpkgs.nixlore.dev>
In-Reply-To: <376176.patch.a082c771468b@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev> <376176.patch.a082c771468b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176#discussion_r1995805895
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grist-core.nix b/nixos/modules/services/web-apps/grist-core.nix
> @@ -0,0 +1,250 @@
> [...]
> +
> +    enableSandboxing = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Isolate untrusted documents in a sandbox.
> +      '';
> +    };

```suggestion
    enableSandboxing = mkEnableOption "isolate untrusted documents in a sandbox";
```

Basically the same, but the description is prefixed with "Whether to".
