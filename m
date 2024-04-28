From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] netdata: 1.44.3 -> 1.45.3
Date: Sun, 28 Apr 2024 16:10:15 +0000
Message-ID: <298641.c2081536362@nixpkgs.nixlore.dev>
In-Reply-To: <298641@nixpkgs.nixlore.dev>
References: <298641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298641#issuecomment-2081536362
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having a couple of issues collecting `podman` (running in rootful mode) metrics:
1. `cgroup-name.sh` requires `jq` and `podman` to use podman's socket API: 
```
netdata[988432]: /nix/store/b200312w0w4lrv1ss0g8y1kic1jmqm41-netdata-1.45.3/libexec/netdata/plugins.d/cgroup-name.sh: line 132: podman: command not found
...
cgroup-name.sh[988461]: Can't find jq command line tool. jq is required for netdata to retrieve container name using /run/podman/podman. sock API, falling back to docker ps
```
Currently can be solved by adding `jq` and `podman` to `systemd.services.netdata.path`, like in https://github.com/NixOS/nixpkgs/pull/274577

2. When running from the non-root user (like `netdata`) `cgroup-network` throws a bunch of permission issues trying to collect info about podman containers:
```
Apr 28 22:42:29 machine cgroup-network[988446]: running: exec /nix/store/b200312w0w4lrv1ss0g8y1kic1jmqm41-netdata-1.45.3/libexec/netdata/plugins.d/cgroup-network-helper.sh --cgroup '/sys/fs/cgroup/machine.slice/libpod-f1aa7ace2f0e23f897e27f2dde7a6e81d66bde5f399c85dd4509fb271b5ba748.scope'
Apr 28 22:42:29 machine netdata[988447]: /nix/store/i0w18x1kghg06jmsavj37b9irblxb9yk-set-environment: line 14: warning: setlocale: LC_MESSAGES: cannot change locale (en_US.UTF-8): No such file or directory
Apr 28 22:42:29 machine netdata[988447]: /nix/store/i0w18x1kghg06jmsavj37b9irblxb9yk-set-environment: line 17: warning: setlocale: LC_NUMERIC: cannot change locale (en_US.UTF-8): No such file or directory
Apr 28 22:42:29 machine netdata[988447]: /nix/store/i0w18x1kghg06jmsavj37b9irblxb9yk-set-environment: line 19: warning: setlocale: LC_TIME: cannot change locale (en_GB.UTF-8): No such file or directory
Apr 28 22:42:29 machine .cgroup-network-helper.sh-wrapped[988451]: searching for network interfaces of cgroup '/sys/fs/cgroup/machine.slice/libpod-f1aa7ace2f0e23f897e27f2dde7a6e81d66bde5f399c85dd4509fb271b5ba748.scope'
Apr 28 22:42:29 machine cgroup-network[988446]: child pid 988447 exited with code 1.
Apr 28 22:42:29 machine cgroup-network[988446]: Cannot open proc_pid_fd() file '/proc/24739/ns/net'
Apr 28 22:42:29 machine cgroup-network[988446]: Cannot open proc_pid_fd() file '/proc/24739/ns/pid'
Apr 28 22:42:29 machine cgroup-network[988446]: Cannot open proc_pid_fd() file '/proc/24739/ns/mnt'
Apr 28 22:42:29 machine cgroup-network[988446]: Cannot open proc_pid_fd() file '/proc/24739/root'
Apr 28 22:42:29 machine cgroup-network[988446]: Cannot open proc_pid_fd() file '/proc/24739/cwd'
Apr 28 22:42:29 machine netdata[985530]: child pid 988446 exited with code 1.
``` 
I tried adding different capabilities to `cgroup-network`, but I have no idea what I'm doing so the result was more or less the same.


Would it be possible to look into those issues in this PR?
