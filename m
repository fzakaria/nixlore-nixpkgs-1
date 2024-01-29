From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 13:02:20 +0000
Message-ID: <283768.rc1469561928@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.8e29cbf5be74@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.8e29cbf5be74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469561928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netmaker/package.nix b/pkgs/by-name/ne/netmaker/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    '';
> +  };
> +  vendorHash = "sha256-t7g6Tozq/QLq0/5bpXNDCJrOPTjMlvcDUaD6EGqII3Y=";
> +
> +  subPackages =
> +    lib.optional withServer "." ++
> +    lib.optional withCLI "cli"
> +  ;

```suggestion
  subPackages = lib.optional withServer "."
    ++ lib.optional withCLI "cli";
```
