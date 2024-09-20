From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gns3-server: fix ubridge support
Date: Fri, 20 Sep 2024 16:38:26 +0000
Message-ID: <303442.rc1768904268@nixpkgs.nixlore.dev>
In-Reply-To: <303442.patch.c1104aee4de8@nixpkgs.nixlore.dev>
References: <303442@nixpkgs.nixlore.dev> <303442.patch.c1104aee4de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303442#discussion_r1768904268
X-GitHub-Login: dani0854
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

```suggestion
          # ubridge needs access to tap and tun devices
          "/dev/net/tap rw"
          "/dev/net/tun rw"
```
Looks like you need tun as well, otherwise I still get the following error:
```
Error while sending command 'bridge add_nio_tap bridge0 tap-gns3-e0': unable to create NIO TAP for bridge 'bridge0': uBridge version 0.9.18 running with libpcap version 1.10.4 (with TPACKET_V3)
Hypervisor TCP control server started (IP 0.0.0.0 port 37651).
create_nio_tap: unable to open TAP device tap-gns3-e0 (Operation not permitted)
```

Interesting enough, on my device it still works with only tun, and without tap.
Either the error message is wrong, or something else is going on behind scene, my networking knowledge is not deep enough.
