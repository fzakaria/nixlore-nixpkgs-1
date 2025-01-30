From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bluetooth: add systemd hardening
Date: Thu, 30 Jan 2025 11:58:29 +0000
Message-ID: <377927.rc1935490008@nixpkgs.nixlore.dev>
In-Reply-To: <377927.patch.58c1ab247b83@nixpkgs.nixlore.dev>
References: <377927@nixpkgs.nixlore.dev> <377927.patch.58c1ab247b83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377927#discussion_r1935490008
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
> @@ -146,10 +143,42 @@ in
> [...]
> -            serviceConfig.ExecStart = [
> -              ""
> -              "${package}/libexec/bluetooth/bluetoothd ${escapeShellArgs args}"
> -            ];
> +            serviceConfig = {
> +              ExecStart = [
> +                ""
> +                "${package}/libexec/bluetooth/bluetoothd ${escapeShellArgs args}"

While we're here, I think this should be using `escapeSystemdExecArgs`?

```suggestion
                (escapeSystemdExecArgs ([ "${package}/libexec/bluetooth/bluetoothd" ] ++ args))
```
