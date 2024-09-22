From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gns3-server: fix ubridge support
Date: Sun, 22 Sep 2024 19:30:51 +0000
Message-ID: <303442.rc1770620021@nixpkgs.nixlore.dev>
In-Reply-To: <303442.rc1768904268@nixpkgs.nixlore.dev>
References: <303442@nixpkgs.nixlore.dev> <303442.rc1768904268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303442#discussion_r1770620021
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gns3-server.nix b/nixos/modules/services/networking/gns3-server.nix
> @@ -227,14 +233,25 @@ in {
> [...]
> +        NoNewPrivileges = lib.mkForce false;
> +        RestrictSUIDSGID = lib.mkForce false;
> +        PrivateUsers = lib.mkForce false;
> +
>          # Hardening
> -        DeviceAllow = lib.optional flags.enableLibvirtd "/dev/kvm";
> +        DeviceAllow = [
> +          "/dev/net/tap rw" # ubridge needs access to tap devices

@dani0854 Thank you for the review!

Oops sorry, I forgot to force push the commit adding `/dev/net/tun rw` to `DeviceAllow`.

`/dev/net/tun rw` is required for ubridge: https://github.com/GNS3/ubridge/blob/2f7798c48e718b44e210d16cf0592dbaa085e9be/src/nio_tap.c#L67
