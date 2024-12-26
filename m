From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] treewide/nixos: remove `with lib;` part 9
Date: Thu, 26 Dec 2024 10:29:56 +0000
Message-ID: <361257.rc1897831313@nixpkgs.nixlore.dev>
In-Reply-To: <361257.patch.382850477a22@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev> <361257.patch.382850477a22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257#discussion_r1897831313
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -152,60 +149,45 @@ in {
> [...]
> -        done
> -        status=$(${statusCommand})
> -        if [[ "$status" == "NeedsLogin" || "$status" == "NeedsMachineAuth" ]]; then
> -          ${lib.getExe cfg.package} up --auth-key "$(cat ${cfg.authKeyFile})${params}" ${escapeShellArgs cfg.extraUpFlags}
> +      script = ''
> +        status=$(${config.systemd.package}/bin/systemctl show -P StatusText tailscaled.service)
> +        if [[ $status != Connected* ]]; then
> +          ${cfg.package}/bin/tailscale up --auth-key 'file:${cfg.authKeyFile}' ${lib.escapeShellArgs cfg.extraUpFlags}

Many removed lines
