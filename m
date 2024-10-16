From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: update sandboxing options
Date: Wed, 16 Oct 2024 18:40:25 +0000
Message-ID: <349041.rc1803621943@nixpkgs.nixlore.dev>
In-Reply-To: <349041.rc1803344199@nixpkgs.nixlore.dev>
References: <349041@nixpkgs.nixlore.dev> <349041.rc1803344199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349041#discussion_r1803621943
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
> +              "~@aio" "~@cpu-emulation" "~@debug" "~@keyring" "~@memlock" "~@mount" "~@obsolete" "~@privileged" "~@resources"

Removed `~@cpu-emulation`, `~@debug` and `~@obsolete`.
Result, if remove `~@privileged` and add `~@chown`:
```
✗ SystemCallFilter=~@privileged                               System call allow list defined for service, and @privileged is included (e.g. capset is allowed)
```
