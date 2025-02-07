From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Unbork journals audit logs and introduce audit option
Date: Fri, 07 Feb 2025 14:33:23 +0000
Message-ID: <379629.rc1946624856@nixpkgs.nixlore.dev>
In-Reply-To: <379629.patch.ff78e34e0b63@nixpkgs.nixlore.dev>
References: <379629@nixpkgs.nixlore.dev> <379629.patch.ff78e34e0b63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379629#discussion_r1946624856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
> @@ -78,6 +79,23 @@ in
> [...]
> +      default = null;
> +      type = lib.types.nullOr lib.types.bool;
> +      description = ''
> +        If enabled systemd-journald will turn on auditing on start-up.
> +        If disabled it will turn it off. If unset it will neither enable nor disable it, leaving the previous state unchanged.
> +
> +        NixOS defaults to leaving this unset as enabling audit without auditd running leads to spamming /dev/kmesg with random messages
> +        and if you enable auditd then  auditd is responsible for turning auditing on.

```suggestion
        and if you enable auditd then auditd is responsible for turning auditing on.
```
