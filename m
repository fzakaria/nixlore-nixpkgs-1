From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cron: fix shellcheck findings with enableStrictShellChecks enabled
Date: Sun, 26 Jan 2025 15:16:32 +0000
Message-ID: <369512.rc1929798030@nixpkgs.nixlore.dev>
In-Reply-To: <369512.patch.62556dea0829@nixpkgs.nixlore.dev>
References: <369512@nixpkgs.nixlore.dev> <369512.patch.62556dea0829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369512#discussion_r1929798030
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/cron.nix b/nixos/modules/services/scheduling/cron.nix
> @@ -125,7 +125,7 @@ in
>          wantedBy = [ "multi-user.target" ];
>  
>          preStart = ''
> -          mkdir -m 710 -p /var/cron
> +          mkdir -m 710 /var/cron || true

```suggestion
          mkdir -p /var/cron
          chmod 0710 /var/cron
```
