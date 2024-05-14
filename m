From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Provide overrideStrategy option for systemd-networkd units
Date: Tue, 14 May 2024 03:12:00 +0000
Message-ID: <310493.c2109194504@nixpkgs.nixlore.dev>
In-Reply-To: <310493@nixpkgs.nixlore.dev>
References: <310493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310493#issuecomment-2109194504
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can define a fresh unit that is higher up in the directory listing (i.e. has `0-foo.network`).

Yes, and also `/etc/systemd/network/80-foo.network` will override `/run/current-system/sw/lib/systemd/network/80-foo.network`, but that's not quite what I would like to do.

I would like to provide an option to _override_ rather than replace systemd-networkd config files.

It would make the [network interface config for containers](https://github.com/NixOS/nixpkgs/pull/140669/files#diff-91d91059c441064a619f846c02eed0ca4090b91e93009dbded012e34210da1ff) shorter and better able to cope with upstream changes.

The option could potentially be useful for overriding (rather than replacing) any network configuration shipped with systemd upstream. At the moment though most upstream `.network` files in systemd are related to container networking.

> Also IIRC you can't override networkd units.

Perhaps that used to be the case, but since at least systemd 255.4 it's possible and documented in the [`systemd.network(5)` man page](https://www.freedesktop.org/software/systemd/man/255/systemd.network.html).

> Did you check whether this actually works for systemd?

Yes. Here is an example of a systemd network configured with a drop-in:

```
[root@example:~]# networkctl status eth0
● 2: eth0
                   Link File: n/a
                Network File: /nix/store/y6mag03hj8b2hnlcj682xvp2aid7yg7y-systemd-255.4/lib/systemd/network/80-container-host0.network
                              └─/etc/systemd/network/80-container-host0.network.d/overrides.conf
                       State: routable (configured)
                Online state: online
                        Type: ether
                        Kind: veth
            Hardware Address: d6:73:8e:0f:9c:b0
                         MTU: 1500 (min: 68, max: 65535)
                       QDisc: noqueue
IPv6 Address Generation Mode: eui64
    Number of Queues (Tx/Rx): 8/8
            Auto negotiation: no
                       Speed: 10Gbps
                      Duplex: full
                        Port: tp
                     Address: 192.168.55.2
                              169.254.89.84
                              fe80::d473:8eff:fe0f:9cb0
                     Gateway: 192.168.55.1
                              fe80::a0bb:5aff:fe42:f780
           Activation Policy: up
         Required For Online: yes
           DHCP6 Client DUID: DUID-EN/Vendor:0000ab11f1abc2fa1306ef1b
                Connected To: tethys on port ve-example

May 07 16:53:43 example systemd-networkd[235]: eth0: Link UP
May 07 16:53:43 example systemd-networkd[235]: eth0: Gained carrier
May 07 16:53:43 example systemd-networkd[235]: eth0: Configuring with /nix/store/y6mag03hj8b2hnlcj682xvp2aid7yg7y-systemd-255.4/lib/systemd/network/80-container-host0.network.
May 07 16:53:44 example systemd-networkd[235]: eth0: Gained IPv6LL
```
