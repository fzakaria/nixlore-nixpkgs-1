From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: interface should be up prior to service finish
Date: Fri, 04 Jul 2025 20:14:35 +0000
Message-ID: <396399.rc2186070813@nixpkgs.nixlore.dev>
In-Reply-To: <396399.patch.b67bf1607c96@nixpkgs.nixlore.dev>
References: <396399@nixpkgs.nixlore.dev> <396399.patch.b67bf1607c96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396399#discussion_r2186070813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -186,14 +189,36 @@ in
> [...]
> +            sleep .5
>            done
> -          status=$(${statusCommand})
> -          if [[ "$status" == "NeedsLogin" || "$status" == "NeedsMachineAuth" ]]; then
> -            ${lib.getExe cfg.package} up --auth-key "$(cat ${cfg.authKeyFile})${params}" ${escapeShellArgs cfg.extraUpFlags}
> -          fi
> +
> +          [[ "$READY" == "1" ]] && systemd-notify --ready

```suggestion
```
