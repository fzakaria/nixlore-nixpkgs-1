From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: Could not acquire lock
Date: Wed, 01 Apr 2026 05:47:18 +0000
Message-ID: <398370.c4167628983@nixpkgs.nixlore.dev>
In-Reply-To: <398370@nixpkgs.nixlore.dev>
References: <398370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398370#issuecomment-4167628983
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reproduced in `Linux 6.19.8, NixOS, 26.05 (Yarara), 26.05.20260316.1b67cee`

```
> journalctl -u nixos-rebuild-switch-to-configuration-1591f4e5
Apr 01 13:42:46 hastur systemd[1]: Starting [systemd-run] /nix/store/35z3lbngxa9fpvzlv22nzq5vj44lf5xc-nixos-system-hastur-26.05.20260316.1b67cee/bin/switch-to-configuration switch...
Apr 01 13:42:46 hastur systemd[1]: Started [systemd-run] /nix/store/35z3lbngxa9fpvzlv22nzq5vj44lf5xc-nixos-system-hastur-26.05.20260316.1b67cee/bin/switch-to-configuration switch.
Apr 01 13:42:46 hastur switch-to-configuration[350524]: Could not acquire lock
Apr 01 13:42:46 hastur systemd[1]: nixos-rebuild-switch-to-configuration-1591f4e5.service: Main process exited, code=exited, status=11/n/a
Apr 01 13:42:46 hastur systemd[1]: nixos-rebuild-switch-to-configuration-1591f4e5.service: Failed with result 'exit-code'.
Apr 01 13:42:46 hastur systemd[1]: nixos-rebuild-switch-to-configuration-1591f4e5.service: Consumed 7ms CPU time over 17ms wall clock time, 3.2M memory peak, 3M read from disk.
```


```
> ps aux | grep switch-to
root      205557  0.0  0.0   9508  2948 ?        Ss   08:45   0:00 /nix/store/5n8i2124w4sa4a8kk9c6qkiv2ry72n45-nixos-system-hastur-26.05.20260316.1b67cee/bin/switch-to-configuration switch
riro      352626  0.0  0.0   6912  2960 pts/0    S+   13:48   0:00 /nix/store/8laf6k81j9ckylrigj3xsk76j69knhvl-gnugrep-3.12/bin/grep --color=auto switch-to
```
