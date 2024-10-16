From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: update sandboxing options
Date: Wed, 16 Oct 2024 21:53:49 +0000
Message-ID: <349041.rc1803841902@nixpkgs.nixlore.dev>
In-Reply-To: <349041.rc1803344199@nixpkgs.nixlore.dev>
References: <349041@nixpkgs.nixlore.dev> <349041.rc1803344199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349041#discussion_r1803841902
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -275,7 +276,7 @@ in
>              RestrictSUIDSGID = true;
>              SystemCallFilter = [
>                "@system-service"
> -              "~@aio" "~@chown" "~@keyring" "~@memlock"
> +              "~@aio" "~@cpu-emulation" "~@debug" "~@keyring" "~@memlock" "~@mount" "~@obsolete" "~@privileged" "~@resources"

Ah, I missed it includes `@default`. Seems correct, to be sure I loaded the syscalls into python sets:
```
>>> system_service - cpu_emulation != system_service
False
>>> system_service - debug != system_service
False
>>> system_service - obsolete != system_service
False
>>> system_service - chown != system_service
True
>>> system_service - privileged != system_service
True
```
