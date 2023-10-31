From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Tue, 31 Oct 2023 21:06:24 +0000
Message-ID: <263375.rc1378166228@nixpkgs.nixlore.dev>
In-Reply-To: <263375.rc1378137328@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.rc1378137328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1378166228
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/benchexec.nix b/nixos/modules/programs/benchexec.nix
> @@ -0,0 +1,95 @@
> [...]
> +      })
> +      (builtins.filter builtins.isInt cfg.users)
> +    );
> +
> +    environment.systemPackages = [ cfg.package ];
> +
> +    systemd = {
> +      enableUnifiedCgroupHierarchy = true;

Yes, my intention here was that enabling BenchExec should error in case it's set to `false`. Probably this should be an assertion then, right.
