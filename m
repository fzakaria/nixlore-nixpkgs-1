From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: interface should be up prior to service finish
Date: Fri, 04 Jul 2025 20:14:29 +0000
Message-ID: <396399.rc2186070753@nixpkgs.nixlore.dev>
In-Reply-To: <396399.patch.b67bf1607c96@nixpkgs.nixlore.dev>
References: <396399@nixpkgs.nixlore.dev> <396399.patch.b67bf1607c96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396399#discussion_r2186070753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -186,14 +189,36 @@ in
> [...]
> +              case "$state" in
> +                NeedsLogin | NeedsMachineAuth)
> +                  echo "Server needs authentication, sending auth key. [state = $state]"
> +                  tailscale up --auth-key "$(cat ${cfg.authKeyFile})${params}" ${escapeShellArgs cfg.extraUpFlags}
> +                  ;;
> +                Running)
> +                  echo "Tailscale is running. [state = $state]"
> +                  READY=1

```suggestion
                  systemd-notify --ready
                  exit 0
```
