From: "networkhermit" <networkhermit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/avahi-daemon: make mdns optional and off by default in nssDatabases.hosts to avoid slow dns resolution
Date: Tue, 27 Feb 2024 13:05:24 +0000
Message-ID: <291108.c1966505654@nixpkgs.nixlore.dev>
In-Reply-To: <291108@nixpkgs.nixlore.dev>
References: <291108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291108#issuecomment-1966505654
X-GitHub-Login: networkhermit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On unstable the option got split into IPv4 and IPv6 and only IPv4 is recommended to be enabled according to upstream as IPv6 often times out, as you have observed.

I just manually tested the nssmdns handling logic of nixos unstable, even if I disable ipv6, it does not work. I firstly reproduced it in my archlinux workstation, then the nixos stable is the same. As nixos is highly reproducible, I doubts that there is something wrong with my DNS/NSS setup, but if it is the router, I can't control it. That said, in my setup the `[!UNAVAIL=return]` is still needed if I upgraded to nixos 24.05 in the future.

1. Make `nsswitch.con` temporarily editable
```bash
cd /etc
sudo mv nsswitch.conf nsswitch.conf.backup
sudo cp nsswitch.conf.backup nsswitch.conf
```

2. Use `mdns4_minimal` and `mdns4`, emulate the behavior of nixos unstable, the dns resolution is still above 5s
```text
hosts:     mymachines mdns4_minimal [NOTFOUND=return] files myhostname dns mdns4
```

```console
$ time ping -c1 -q github.com
PING github.com (20.205.243.166) 56(84) bytes of data.

--- github.com ping statistics ---
1 packets transmitted, 1 received, 0% packet loss, time 0ms
rtt min/avg/max/mdev = 90.643/90.643/90.643/0.000 ms

real    0m5.125s
user    0m0.001s
sys     0m0.001s
```
3. Remove the trailing `mdns4` entry, the dns resolution is below 100ms
```text
hosts:     mymachines mdns4_minimal [NOTFOUND=return] files myhostname dns
```

```console
$ time ping -c1 -q github.com
PING github.com (20.205.243.166) 56(84) bytes of data.

--- github.com ping statistics ---
1 packets transmitted, 1 received, 0% packet loss, time 0ms
rtt min/avg/max/mdev = 93.290/93.290/93.290/0.000 ms

real    0m0.206s
user    0m0.001s
sys     0m0.001s
```

P.S.

I changed the shell from fish to bash, so the timing format changed.

Some related article:
> With Avahi upstream maintainer hat on, I would say it still makes sense 
to have separate mdns*_minimal and mdns? modules. I would say mdns 
(non-minimal) should be rarely needed, because by default it should be 
used just for *.local names.
* https://lists.fedorahosted.org/archives/list/devel@lists.fedoraproject.org/thread/WCZ73YQYF7ULX674Q72DCJQV7M5C6VRY/?sort=date
* https://bugs.launchpad.net/ubuntu/+source/nss-mdns/+bug/94940

Edited:

@SuperSandro2000 

> I quickly skimmed over the packages and they all do not contain explanations about why this should or should not be added or what are their thoughts on `UNAVAIL=return`.

I have not request to add `[NOTFOUND=return]` after `dns` in the nsswitch, that's just my workaround. What I really want to do is to remove/bypass the last full `mdns`/`mdns4`, because that entry greatly slows down my dns resolution. And the minimal version of nssmdns `mdns*_minimal` satisfies all my needs.

Also, I can confirm that both archlinux and fedora have `resolve [!UNAVAIL=return]` in their default `nsswitch.conf` (but not `dns` with `[!UNAVAIL=return]`).
