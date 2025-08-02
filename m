From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixiecore: 2020-03-25 -> 0-unstable-2024-05-31 + add myself as maintainer
Date: Sat, 02 Aug 2025 23:58:42 +0000
Message-ID: <378513.rc2249465332@nixpkgs.nixlore.dev>
In-Reply-To: <378513.patch.76c02f4898e0@nixpkgs.nixlore.dev>
References: <378513@nixpkgs.nixlore.dev> <378513.patch.76c02f4898e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378513#discussion_r2249465332
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixiecore/package.nix b/pkgs/by-name/pi/pixiecore/package.nix
> @@ -2,31 +2,70 @@
> [...]
> +    go-bindata
> +  ];
> +  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error" ];
> +  preBuild = lib.optionalString rebuildIpxe ''
> +    # don't run in our go-modules phase but only in the normal build phase
> +    if echo $NIX_CFLAGS_COMPILE | grep -q xz; then
> +      rm -rf ./third_party/ipxe
> +      cp -r ${ipxe.src} ./third_party/ipxe

@Mic92 This replacing of `ipxe` **breaks** NixOS installer (25.05, commit 7282cb574e0607e65224d33be8241eae7cfe0979) Netbooting for me on a Thinkpad E550.

Forcing `rebuildIpxe = false;` fixes it.

I encountered that when following https://wiki.nixos.org/w/index.php?title=Netboot

The error shown on the booting PC is:

```
iPXE initialising devices...
autoexec.ipxe... Operation not supported (https://ipxe.org/3c126083)
```

The `pixiecore` output log is:

```
2025/08/03 01:07:09 [Init] Starting Pixiecore goroutines
2025/08/03 01:07:22 [DHCP] Got valid request to boot 50:7b:9d:29:4f:c7 (X64)
2025/08/03 01:07:22 [DHCP] Offering to boot 50:7b:9d:29:4f:c7
2025/08/03 01:07:25 [DHCP] Ignoring packet from 50:7b:9d:29:4f:c7: packet is DHCPREQUEST, not DHCPDISCOVER
2025/08/03 01:07:26 [PXE] Ignoring packet from 50:7b:9d:29:4f:c7 (192.168.2.160:4011): packet is DHCPREQUEST, not DHCPDISCOVER
2025/08/03 01:07:26 [TFTP] clamping blocksize to "192.168.2.160:1462": 1468 -> 1450
2025/08/03 01:07:26 [TFTP] Send of "50:7b:9d:29:4f:c7/2" to 192.168.2.160:1462 failed: "192.168.2.160:1462": sending OACK: client aborted transfer: User aborted the transfer
2025/08/03 01:07:27 [TFTP] clamping blocksize to "192.168.2.160:1463": 1468 -> 1450
2025/08/03 01:07:28 [TFTP] Sent "50:7b:9d:29:4f:c7/2" to 192.168.2.160:1463
2025/08/03 01:07:28 [TFTP] unable to extract mac from request:not found
```

With `rebuildIpxe = false;` the success output is:

```
2025/08/03 01:44:50 [Init] Starting Pixiecore goroutines
2025/08/03 01:45:11 [DHCP] Got valid request to boot 50:7b:9d:29:4f:c7 (X64)
2025/08/03 01:45:11 [DHCP] Offering to boot 50:7b:9d:29:4f:c7
2025/08/03 01:45:14 [DHCP] Ignoring packet from 50:7b:9d:29:4f:c7: packet is DHCPREQUEST, not DHCPDISCOVER
2025/08/03 01:45:14 [PXE] Ignoring packet from 50:7b:9d:29:4f:c7 (192.168.2.160:4011): packet is DHCPREQUEST, not DHCPDISCOVER
2025/08/03 01:45:15 [TFTP] clamping blocksize to "192.168.2.160:1209": 1468 -> 1450
2025/08/03 01:45:15 [TFTP] Send of "50:7b:9d:29:4f:c7/2" to 192.168.2.160:1209 failed: "192.168.2.160:1209": sending OACK: client aborted transfer: User aborted the transfer
2025/08/03 01:45:15 [TFTP] clamping blocksize to "192.168.2.160:1210": 1468 -> 1450
2025/08/03 01:45:16 [TFTP] Sent "50:7b:9d:29:4f:c7/2" to 192.168.2.160:1210
2025/08/03 01:45:17 [DHCP] Got valid request to boot 50:7b:9d:29:4f:c7 (X64)
2025/08/03 01:45:17 [DHCP] Offering to boot 50:7b:9d:29:4f:c7
2025/08/03 01:45:18 [DHCP] Ignoring packet from 50:7b:9d:29:4f:c7: packet is DHCPREQUEST, not DHCPDISCOVER
2025/08/03 01:45:18 [HTTP] Get bootspec for 50:7b:9d:29:4f:c7 took 1.329µs
2025/08/03 01:45:18 [HTTP] Construct ipxe script for 50:7b:9d:29:4f:c7 took 187.226µs
2025/08/03 01:45:18 [HTTP] Sending ipxe boot script to 192.168.2.159:51281
2025/08/03 01:45:18 [HTTP] Writing ipxe script to 50:7b:9d:29:4f:c7 took 135.96µs
2025/08/03 01:45:18 [HTTP] handleIpxe for 50:7b:9d:29:4f:c7 took 575.377µs
2025/08/03 01:45:19 [HTTP] Sent file "kernel" to 192.168.2.159:51281
2025/08/03 01:45:32 [HTTP] Sent file "initrd-0" to 192.168.2.159:51281
2025/08/03 01:45:51 [DHCP] Ignoring packet from 50:7b:9d:29:4f:c7: not a PXE boot request (missing option 93)
2025/08/03 01:45:51 [DHCP] Ignoring packet from 50:7b:9d:29:4f:c7: packet is DHCPREQUEST, not DHCPDISCOVER
```
