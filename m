From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nohang: init at 0.2.0, nixos/nohang: init
Date: Fri, 30 May 2025 07:12:42 +0000
Message-ID: <409254.rc2115283119@nixpkgs.nixlore.dev>
In-Reply-To: <409254.patch.12c0a7fc520a@nixpkgs.nixlore.dev>
References: <409254@nixpkgs.nixlore.dev> <409254.patch.12c0a7fc520a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409254#discussion_r2115283119
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nohang.nix b/nixos/modules/services/system/nohang.nix
> @@ -0,0 +1,105 @@
> [...]
> +        "man:nohang(8)"
> +        "https://github.com/hakavlad/nohang"
> +      ];
> +      after = [ "sysinit.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart =
> +          "${cfg.package}/bin/nohang --monitor --config "

```suggestion
          "${lib.getExe cfg.package} --monitor --config "
```
