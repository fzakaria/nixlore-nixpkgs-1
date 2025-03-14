From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init grist core at 1.5.1
Date: Fri, 14 Mar 2025 15:47:35 +0000
Message-ID: <376176.rc1995811221@nixpkgs.nixlore.dev>
In-Reply-To: <376176.patch.a082c771468b@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev> <376176.patch.a082c771468b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176#discussion_r1995811221
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grist-core.nix b/nixos/modules/services/web-apps/grist-core.nix
> @@ -0,0 +1,250 @@
> [...]
> +            };
> +
> +            GVISOR_FLAGS = mkOption {
> +              type = str;
> +              default = "-rootless -debug";
> +              description = ''
> +                The flags that are passed on to gVisor when creating a sandbox.
> +              '';

```suggestion
              type = list;
              default = [
              	"-rootless"
              	"-debug"
              ];
              apply = concatStringsSep " ";
              description = ''
                The flags that are passed on to gVisor when creating a sandbox.
              '';
```

Structuring options like these as a list is preferable. You can transform them into a string using `apply`.
