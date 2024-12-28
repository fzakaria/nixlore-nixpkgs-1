From: "stratdev3" <stratdev3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: podman error with slirp4netns/pasta in systemd user services [nixos 24.11]
Date: Sat, 28 Dec 2024 14:41:10 +0000
Message-ID: <368830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368830
X-GitHub-Login: stratdev3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The podman v5.2.3 provided by Nixos 24.11 has some serious issues.
Combining with systemd user service, it simply does not work.

## Steps To Reproduce

Steps to reproduce the behavior:

```
    users.users.toto = {
        isNormalUser = true;
        linger = true;
        autoSubUidGidRange = true;
    };

    systemd.user.services.toto = {
        enable = true;
        unitConfig = { ConditionUser = "toto"; };
        wantedBy = [ "default.target" ];
        wants = [ "network.target" ];
        description = "toto container";
        path = [ "/run/wrappers" ];
        serviceConfig =
        let
            podmancli = "${config.virtualisation.podman.package}/bin/podman";
            podname = "nginx";
            image = "nginx";
            cid = "%t/podman/%n.cid";
            pid = "%t/podman/%n.pid";
            startpre = [
                "${pkgs.coreutils-full}/bin/rm -f ${cid} ${pid}"
                "-${podmancli} stop --ignore ${podname}"
                "${podmancli} rm --volumes --force --ignore ${podname}"
            ];
            stoppost = [
                "${podmancli} stop --ignore ${podname}"
                "${podmancli} rm --volumes --force --ignore ${podname}"
                "${pkgs.coreutils-full}/bin/rm -f ${cid} ${pid}"
            ];
        in
        {
            ExecStartPre = startpre;
            ExecStart = "${podmancli} run " +
                "--rm " +
                "--replace " +
                "--name=${podname} " +
                "--conmon-pidfile=${pid} " +
                "--cidfile=${cid} " +
                "--cgroups=split " +
                "--sdnotify=conmon " +
                "--log-driver=journald " +
                "--name=${podname} " +
                #"--net=slirp4netns " +
                "-p 127.0.0.1:8082:80 " +
                "-d " +
                "${image}";
            ExecStop = "${podmancli} stop ${podname}";
            ExecStopPost = stoppost;
            Delegate="yes";
            Type = "notify";
            NotifyAccess = "all";
            SyslogIdentifier="%N";
            Restart = "no";
            TimeoutStopSec = 70;
        };
    };

```


## Expected behavior

The toto container service should be started but it fails : 

```
Dec 28 14:28:20 server systemd[2381]: Failed to start toto container.
Dec 28 14:28:20 server systemd[2381]: toto.service: Failed with result 'exit-code'.
Dec 28 14:28:20 server systemd[2381]: toto.service: Main process exited, code=exited, status=126/n/a
Dec 28 14:28:20 server toto[2588]: Couldn't set IPv4 route(s) in guest: Invalid argument
Dec 28 14:28:20 server toto[2588]: Error: pasta failed with exit code 1:
Dec 28 14:28:20 server pasta[2612]: Couldn't set IPv4 route(s) in guest: Invalid argument
```

## Additional context

This a podman/pasta [recent issue](https://github.com/containers/podman/issues/22197) : the time the container is started, the network is not available for pasta but user service can't wait for systemd system target.

## Workaround (update 2024-12-29)

cat `/etc/nixos/podman-workaround.nix`

```
#
# PODMAN WORKAROUND
#
{ config, pkgs, ... }:

{

    systemd.user.services.podmanworkaround = {
        enable = true;
        description = "User-level proxy to system-level multi-user.target";
        documentation = [
            "https://github.com/containers/podman/issues/22197"
            "man:podman-systemd.unit(5)"
        ];
        wantedBy = [ "default.target" ];
        after = [ "network.target" ];
        path = [ "/run/wrappers" ];
        serviceConfig = {
            Type = "oneshot";
            # Set a timeout as by default oneshot does not have one and in case network-online.target
            # never comes online we do not want to block forever, 90s is the default systemd unit timeout.
            TimeoutStartSec = 90;
            ExecStart = "${pkgs.bash}/bin/bash -c 'until systemctl is-active multi-user.target; do echo wait for multi-user.target; sleep 0.5; done; echo multi-user.target is active'";
            RemainAfterExit = "yes";
        };
    };

    systemd.user.targets.podmanworkaround = {
        enable = true;
        description = "User-level multi-user.target";
        documentation = [
            "https://github.com/containers/podman/issues/22197"
            "man:podman-systemd.unit(5)"
        ];
        requires = [ "podmanworkaround.service" ];
        wants = [ "podmanworkaround.service" ];
        after = [ "podmanworkaround.service" ];
    };

}
```

and then, change toto service to this 

```
systemd.user.services.toto = {
        enable = true;
        unitConfig = { ConditionUser = "toto"; };
	wantedBy = [ "default.target" ];
	requires = [ "podmanworkaround.target" ];
        after = [ "podmanworkaround.target" ];
        ...
};

```

## Notify maintainers

Please consider upgrading to the last version of podman and passt (pasta) in Nixos 24.11.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368830
