From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard fails with useNetworkd = true if ipv6 is disabled
Date: Mon, 23 Dec 2024 08:23:14 +0000
Message-ID: <367370.c2559142412@nixpkgs.nixlore.dev>
In-Reply-To: <367370@nixpkgs.nixlore.dev>
References: <367370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367370#issuecomment-2559142412
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried switching to the commit prior to the re-enable 6bc8dcc6308d33a0034b3d5afdfa9c9b23a1de80: This one works.

For the re-enable commit e5a456f26f4694449bcffae3012d1377b3f09506; networkd fails to start entirely, even during a reboot.

```
Dec 23 07:53:24 systemd-executor[1333]: Failed to deserialize: Invalid argument
Dec 23 07:53:24 systemd[1]: systemd-networkd.service: Main process exited, code=exited, status=1/FAILURE
Dec 23 07:53:24 systemd[1]: systemd-networkd.service: Failed with result 'exit-code'.
Dec 23 07:53:24 systemd[1]: Failed to start Network Configuration.
Dec 23 07:53:24 systemd[1]: Dependency failed for Enable Persistent Storage in systemd-networkd.
Dec 23 07:53:24 systemd[1]: systemd-networkd-persistent-storage.service: Job systemd-networkd-persistent-storage.service/start failed with result 'dependency'.
Dec 23 07:53:24 systemd[1]: Dependency failed for Extra networking commands..
Dec 23 07:53:24 systemd[1]: network-local-commands.service: Job network-local-commands.service/start failed with result 'dependency'.
```

Looks like the above was fixed by e83abe23cb19510523603f7609703037a484e444.

---

Finally, I re-enabled ipv6 and put the build back on the master branch: this one appears to be working, so I surmise something is going wrong when ipv6 is disabled.
