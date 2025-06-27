From: "dinvlad" <dinvlad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kata-runtime: networking fails silently
Date: Fri, 27 Jun 2025 03:20:36 +0000
Message-ID: <420414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420414
X-GitHub-Login: dinvlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When launching Docker containers using Kata runtime, their network interface is missing (the only one remaining is localhost).

### Steps to reproduce

1. Define
```nix
  virtualisation.docker.daemon.settings.runtimes.kata.runtimeType = "${pkgs.kata-runtime}/bin/containerd-shim-kata-v2";
```

2. Run
```
docker run --rm -it --runtime kata alpine ifconfig
lo        Link encap:Local Loopback  
          inet addr:127.0.0.1  Mask:255.0.0.0
          inet6 addr: ::1/128 Scope:Host
          UP LOOPBACK RUNNING  MTU:65536  Metric:1
          RX packets:0 errors:0 dropped:0 overruns:0 frame:0
          TX packets:0 errors:0 dropped:0 overruns:0 carrier:0
          collisions:0 txqueuelen:1000 
          RX bytes:0 (0.0 B)  TX bytes:0 (0.0 B)
```

3. Run
```
docker run --rm -it alpine ifconfig 
eth0      Link encap:Ethernet  HWaddr 8A:C1:E4:81:FC:68  
          inet addr:172.17.0.4  Bcast:172.17.255.255  Mask:255.255.0.0
          UP BROADCAST RUNNING MULTICAST  MTU:1500  Metric:1
          RX packets:1 errors:0 dropped:0 overruns:0 frame:0
          TX packets:1 errors:0 dropped:0 overruns:0 carrier:0
          collisions:0 txqueuelen:0 
          RX bytes:110 (110.0 B)  TX bytes:42 (42.0 B)

lo        Link encap:Local Loopback  
          inet addr:127.0.0.1  Mask:255.0.0.0
          inet6 addr: ::1/128 Scope:Host
          UP LOOPBACK RUNNING  MTU:65536  Metric:1
          RX packets:0 errors:0 dropped:0 overruns:0 frame:0
          TX packets:0 errors:0 dropped:0 overruns:0 carrier:0
          collisions:0 txqueuelen:1000 
          RX bytes:0 (0.0 B)  TX bytes:0 (0.0 B)
```

4. Run `docker run --rm -it --runtime kata --name kata-test alpine` in one terminal and inspect the container in another:
```
docker inspect kata-test | tail -n40
        "NetworkSettings": {
            "Bridge": "",
            "SandboxID": "44810f6b36243496bd375e4c3a6c7cb351da8ac3f0b8226cfbb8a8b75d9b259e",
            "SandboxKey": "/var/run/docker/netns/44810f6b3624",
            "Ports": {},
            "HairpinMode": false,
            "LinkLocalIPv6Address": "",
            "LinkLocalIPv6PrefixLen": 0,
            "SecondaryIPAddresses": null,
            "SecondaryIPv6Addresses": null,
            "EndpointID": "67a78676d065cc444b1e789866a08f1db0ef1e7221a6feaa6190e092e07609a8",
            "Gateway": "172.17.0.1",
            "GlobalIPv6Address": "",
            "GlobalIPv6PrefixLen": 0,
            "IPAddress": "172.17.0.4",
            "IPPrefixLen": 16,
            "IPv6Gateway": "",
            "MacAddress": "c6:96:6f:86:85:38",
            "Networks": {
                "bridge": {
                    "IPAMConfig": null,
                    "Links": null,
                    "Aliases": null,
                    "MacAddress": "c6:96:6f:86:85:38",
                    "DriverOpts": null,
                    "GwPriority": 0,
                    "NetworkID": "4a5d570b764b623be675ca4b84002d810eed8c2308b44f49a4b7a10a233fdb84",
                    "EndpointID": "67a78676d065cc444b1e789866a08f1db0ef1e7221a6feaa6190e092e07609a8",
                    "Gateway": "172.17.0.1",
                    "IPAddress": "172.17.0.4",
                    "IPPrefixLen": 16,
                    "IPv6Gateway": "",
                    "GlobalIPv6Address": "",
                    "GlobalIPv6PrefixLen": 0,
                    "DNSNames": null
                }
            }
        }
    }
]
```
So the IP gets assigned, but the network interface is not created.

5. Observe nothing in Docker logs:
```
Jun 26 23:14:58 homelab kata[694550]: time="2025-06-26T23:14:58.720886983-04:00" level=warning msg="Could not add /dev/mshv to the devices cgroup" name=containerd-shim-v2 pid=694550 sandbox=78691cefb9277a81b50be4bb8b60e051b3029c95d38b43b35eb70aa4677515da source=cgroups
Jun 26 23:14:58 homelab dockerd[680887]: time="2025-06-26T23:14:58.720886983-04:00" level=warning msg="Could not add /dev/mshv to the devices cgroup" name=containerd-shim-v2 pid=694550 sandbox=78691cefb9277a81b50be4bb8b60e051b3029c95d38b43b35eb70aa4677515da source=cgroups
Jun 26 23:15:04 homelab 78691cefb927[680830]: [24B blob data]
Jun 26 23:15:04 homelab 78691cefb927[680830]: lo        Link encap:Local Loopback  
Jun 26 23:15:04 homelab 78691cefb927[680830]:           inet addr:127.0.0.1  Mask:255.0.0.0
Jun 26 23:15:04 homelab 78691cefb927[680830]:           inet6 addr: ::1/128 Scope:Host
Jun 26 23:15:04 homelab 78691cefb927[680830]:           UP LOOPBACK RUNNING  MTU:65536  Metric:1
Jun 26 23:15:04 homelab 78691cefb927[680830]:           RX packets:0 errors:0 dropped:0 overruns:0 frame:0
Jun 26 23:15:04 homelab 78691cefb927[680830]:           TX packets:0 errors:0 dropped:0 overruns:0 carrier:0
Jun 26 23:15:04 homelab 78691cefb927[680830]:           collisions:0 txqueuelen:1000 
Jun 26 23:15:04 homelab 78691cefb927[680830]:           RX bytes:0 (0.0 B)  TX bytes:0 (0.0 B)
Jun 26 23:15:04 homelab 78691cefb927[680830]:
```
(the only part that might be relevant perhaps is `/dev/mshv` missing? but seems like that's a red herring: https://github.com/kata-containers/kata-containers/issues/6656)

### Expected behaviour

The container should be created with a network interface attached

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I have also tested the previous version of `kata-containers` (`3.7.0`) and it appears to have the same issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3, NixOS, 25.11 (Xantusia), 25.11.20250624.30a61f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05, nixos-unstable"`
 - channels(denis): `""`
 - nixpkgs: `/nix/store/1l4nm55xcq55cdp1xz3x5mfgr4c24058-source`

### Notify maintainers

@thomasjm

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420414
