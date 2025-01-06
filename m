From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: update sandboxing options
Date: Mon, 06 Jan 2025 19:22:04 +0000
Message-ID: <349041.rc1904545525@nixpkgs.nixlore.dev>
In-Reply-To: <349041.rc1903299189@nixpkgs.nixlore.dev>
References: <349041@nixpkgs.nixlore.dev> <349041.rc1903299189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349041#discussion_r1904545525
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -275,7 +276,7 @@ in
>              RestrictSUIDSGID = true;
>              SystemCallFilter = [
>                "@system-service"
> -              "~@aio" "~@chown" "~@keyring" "~@memlock"
> +              "~@aio" "~@keyring" "~@memlock" "~@mount" "~@privileged" "~@resources"

He is included in '@privileged' group:
```
systemd-analyze syscall-filter @privileged
```

```
@privileged
    # All system calls which need super-user capabilities
    @chown
    @clock
    @module
    @raw-io
    @reboot
    @swap
    _sysctl
    acct
...
```
