From: "TuxCoder" <TuxCoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prometheus-ipmi failes to get local ipmi data
Date: Thu, 04 Jan 2024 15:39:59 +0000
Message-ID: <278720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278720
X-GitHub-Login: TuxCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Wrong permission management in systemd service file.
with message:
`error="error running ipmimonitoring: exit status 1: /nix/store/zfvw9wzhlz1a55wjyl9g75l6zhyjxy14-freeipmi-1.6.11/sbin/ipmi-sensors: permission denied\n"`

### Steps To Reproduce
Steps to reproduce the behavior:
1. have a server with ipmi support
2. `services.prometheus.exporters.ipmi.enable=true`
3.  `curl "localhost:9290/metrics"` 

### Expected behavior
get Ipmi monitor data

### Additional context
`prometheus-ipmi` uses `freeipmi` underneath that needs more access as an unprivileged user  as described here:
https://github.com/prometheus-community/ipmi_exporter#running-as-unprivileged-user

currently the service is configured as a separate user eg. `ipmi-exporter`.
without a configuration or requirement of root.

I got it working with this hack:
```nix
systemd.services.prometheus-ipmi-exporter.serviceConfig = {
  PrivateDevices = false;
  DeviceAllow = lib.mkOverride 10 true;
};
```

I'm not quite sure how to fix this nicely without running this service by default as root.
otherwise we could add this params with a config parameter here:
`nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix`
eg.
```nix
{
  ...
  extraOpts.export_local = mkEnable "enable local export";
  serviceOpts.serviceConfig = {
    ...
  } // (mkIf cfg.export_local {
      User="root";
      PrivateDevices = false;
      DeviceAllow = lib.mkOverride 10 true; # allow all devices
  });
}
```

I tried to look with strace what goes wrong and it lookgs like it tries to access a bunch of different devices,
one of the main ones is `/dev/ipmi0`, but also some things in `/sys/*` and other places


### Notify maintainers

@WilliButz - exportes
@snaar  - made ipmi exporter

Thanks and write if you need anything to that I could test, I'm not so into systemd permission management.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278720
