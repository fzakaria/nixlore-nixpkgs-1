From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nohang: init at 0.2.0, nixos/nohang: init
Date: Fri, 30 May 2025 07:13:31 +0000
Message-ID: <409254.rc2115284225@nixpkgs.nixlore.dev>
In-Reply-To: <409254.patch.12c0a7fc520a@nixpkgs.nixlore.dev>
References: <409254@nixpkgs.nixlore.dev> <409254.patch.12c0a7fc520a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409254#discussion_r2115284225
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nohang.nix b/nixos/tests/nohang.nix
> @@ -0,0 +1,58 @@
> [...]
> +        services.nohang.enable = true;
> +        # disable other oom killers just in case
> +        systemd.oomd.enable = false;
> +
> +        systemd.services.testbloat = {
> +          description = "Create a lot of memory pressure";
> +          serviceConfig = {
> +            ExecStart = "${pkgs.coreutils}/bin/tail /dev/zero";

```suggestion
            ExecStart = "${lib.getExe' pkgs.coreutils "tail"} /dev/zero";
```
